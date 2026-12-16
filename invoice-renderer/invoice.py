"""Private, stateless A4 renderer. Only Order reads customer data and stores PDFs."""
import json
import unicodedata
from datetime import datetime, timedelta, timezone
from io import BytesIO
from pathlib import Path

from reportlab.lib.colors import HexColor
from reportlab.lib.pagesizes import A4
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen.canvas import Canvas

for key, weight in [('R', 'Regular'), ('B', 'Bold')]:
    pdfmetrics.registerFont(TTFont(key, str(Path(__file__).parent / 'fonts' / f'BeVietnamPro-{weight}.ttf')))

W, H = A4
LEFT, RIGHT = 38, W - 38
INK, PURPLE, MUTED = '#1B1B2D', '#4936CE', '#61617A'
PAPER, FAINT, RULE = '#FFFFFF', '#F2F0FF', '#E1E2ED'
VN = timezone(timedelta(hours=7))


def wrap(text, width, font, size):
    words = unicodedata.normalize('NFC', text).split()
    result, line = [], ''
    for word in words:
        if line and pdfmetrics.stringWidth(line + ' ' + word, font, size) > width:
            result.append(line)
            line = ''
        if pdfmetrics.stringWidth(word, font, size) > width:
            for char in word:
                if pdfmetrics.stringWidth(line + char, font, size) > width:
                    result.append(line)
                    line = ''
                line += char
        else:
            line = (line + ' ' + word).strip()
    return result + [line]


def money(number):
    return f'{number:,}'.replace(',', '.') + ' ₫'


def render(order):
    stream = BytesIO()
    pdf = Canvas(stream, pagesize=A4, invariant=1, pageCompression=1)
    number = f"AK-{order['id']:06d}"
    date = datetime.fromisoformat(order['created_at']).astimezone(VN).strftime('%d/%m/%Y  ·  %H:%M')
    pdf.setTitle('Hóa đơn bán hàng ' + number)
    pdf.setAuthor('Anh Khôi')
    pdf.setCreator('Anh Khôi')
    items = order['items']
    units = sum(i['quantity'] for i in items)
    if not items or order['total'] != sum(i['quantity'] * i['price'] for i in items):
        raise ValueError('Order totals do not match')

    def text(x, y, string, size=10, font='R', color=INK, right=False, limit=None):
        if limit:
            size = min(size, size * limit / max(1, pdfmetrics.stringWidth(string, font, size)))
        pdf.setFont(font, size)
        pdf.setFillColor(HexColor(color))
        (pdf.drawRightString if right else pdf.drawString)(x, H-y, string)

    def box(x, y, width, height, radius, color):
        pdf.setFillColor(HexColor(color))
        pdf.roundRect(x, H-y-height, width, height, radius, stroke=0, fill=1)

    def rule(y):
        box(LEFT, y, RIGHT-LEFT, .75, 0, RULE)

    # Pre-compute row heights for repeated headings, page numbers and totals.
    names = wrap(order['recipient'], 268, 'B', 11)
    address = wrap(order['address'], 268, 'R', 9.5)
    card_height = max(117, 65 + len(names)*15 + len(address)*13)
    first_table = 135 + card_height
    pages = [[]]
    y = first_table + 32
    for index, item in enumerate(items, 1):
        product = wrap(item['name'], 195, 'B', 10)
        sku = wrap(item['sku'], 195, 'R', 8.5)
        while product or sku:
            available = (755 - y - 20) // 14
            if available < 2:
                pages.append([])
                y = 134
                available = (755 - y - 20) // 14
            part = product[:available]
            codes = sku[:available-len(part)]
            product, sku = product[len(part):], sku[len(codes):]
            height = 20 + 14 * (len(part) + len(codes))
            if not product and not sku and index == len(items) and y+height+131 > 758:
                pages.append([])
                y = 134
            pages[-1].append((index, item, part, codes, height, not product and not sku))
            y += height
    if y + 131 > 758:
        pages.append([])

    for page, rows in enumerate(pages, 1):
        box(0, 0, W, 6, 0, PURPLE)
        box(LEFT, 36, 36, 36, 11, PURPLE)
        for j, length in enumerate([9, 17, 24, 14, 8]):
            box(46+j*4.4, 54-length/2, 2.6, length, 1.3, PAPER)
        text(83, 62, 'Anh Khôi', 23, 'B')
        text(83+pdfmetrics.stringWidth('Anh Khôi','B',23),62,'.',23,'B',PURPLE)
        text(RIGHT, 49, 'HÓA ĐƠN BÁN HÀNG', 17, 'B', INK, True)
        text(RIGHT, 69, number, 11, 'B', PURPLE, True)
        y = 102
        if page == 1:
            box(LEFT, 86, RIGHT-LEFT, card_height, 13, FAINT)
            text(54, 110, 'NGƯỜI NHẬN', 8.7, 'B', PURPLE)
            top = 131
            for name in names:
                text(54, top, name, 11, 'B')
                top += 15
            text(54, top, order['phone'], 9.5)
            top += 15
            for line in address:
                text(54, top, line, 9.5, color=MUTED)
                top += 13
            box(339, 102, .75, card_height-32, 0, '#D8D3F8')
            text(357,110,'THÔNG TIN ĐƠN HÀNG',8.7,'B',PURPLE)
            text(357,131,'Đơn #'+str(order['id']),11,'B')
            text(357,147,date,9.5)
            text(357,168,'Thanh toán khi nhận hàng',9.5,'R',MUTED)
            text(LEFT, first_table-14, f'Chi tiết sản phẩm  ({units})', 12, 'B')
            y = first_table
        else:
            text(LEFT,91,'Chi tiết đơn hàng  ·  tiếp theo',9,'B',MUTED)
        box(LEFT,y,RIGHT-LEFT,32,7,PURPLE)
        for x, label, right in [(49,'STT',False),(83,'Sản phẩm / SKU',False),(314,'SL',True),(429,'Đơn giá',True),(545,'Thành tiền',True)]:
            text(x,y+20,label,9,'B',PAPER,right)
        y += 32
        for index,item,product,sku,height,last in rows:
            text(50,y+20,str(index).zfill(2),9,'B',MUTED)
            top=y+20
            for line in product:
                text(83,top,line,10,'B')
                top+=14
            for line in sku:
                text(83,top,line,8.5,'R',MUTED)
                top+=14
            if last:
                text(314,y+20,str(item['quantity']),10,'R',INK,True)
                text(429,y+20,money(item['price']),10,'R',INK,True,105)
                text(545,y+20,money(item['quantity']*item['price']),10,'B',INK,True,107)
            y+=height
            rule(y)
        if page==len(pages):
            total = money(order['total'])
            text(300,y+24,'Tiền hàng',10,'R',MUTED)
            text(545,y+24,total,10,'B',INK,True,147)
            text(300,y+46,'Phí giao hàng',10,'R',MUTED)
            text(545,y+46,'Miễn phí',10,'B','#157257',True)
            box(LEFT,y+62,RIGHT-LEFT,52,10,FAINT)
            text(53,y+94,'Tổng tiền COD',13,'B',PURPLE)
            text(541,y+95,total,18,'B',PURPLE,True,290)
        else:
            text(RIGHT,769,'Tiếp theo ở trang '+str(page+1),8.5,'R',MUTED,True)
        rule(780)
        text(LEFT,799,'Cảm ơn bạn đã mua sắm tại Anh Khôi!',10,'B',PURPLE)
        text(RIGHT,799,f'Trang {page} / {len(pages)}',9,'B',MUTED,True)
        text(LEFT,816,'Chứng từ mô phỏng của đồ án. Không thay thế hóa đơn GTGT hoặc biên nhận thanh toán.',8.5,'R',MUTED)
        pdf.showPage()
    pdf.save()
    return stream.getvalue()


def app(environ, start_response):
    if environ['PATH_INFO'] != '/render' or environ['REQUEST_METHOD'] != 'POST':
        start_response('404 Not Found', [])
        return [b'']
    length = int(environ.get('CONTENT_LENGTH') or 0)
    if length > 2_000_000:
        start_response('413 Payload Too Large', [])
        return [b'']
    try:
        data = render(json.loads(environ['wsgi.input'].read(length or 2_000_001)))
    except (ValueError, KeyError, TypeError, OverflowError):
        start_response('400 Bad Request', [])
        return [b'']
    start_response('200 OK', [('Content-Type','application/pdf'),('Content-Length',str(len(data)))])
    return [data]
