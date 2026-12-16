package vn.mach;

import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import org.springframework.web.util.HtmlUtils;

record OrderTemplate(String subject, String text, String html) {
  private static String esc(String s) {
    return HtmlUtils.htmlEscape(s, "UTF-8");
  }

  private static String money(long price) {
    return String.format(Locale.GERMANY, "%,d", price) + " ₫";
  }

  private static String progress(int step) {
    String[] labels = { "Đã đặt", "Đã xác nhận", "Hoàn tất" };
    StringBuilder row = new StringBuilder();
    for (int i = 0; i < 3; i++) {
      String color =
        i <= step ? (step == 2 ? "#137457" : "#4936ce") : "#d4d4e1";
      row.append(
        """
        <td width="33%%" style="padding:0 3px 0 0">
        <div style="background:%s;height:5px;border-radius:10px;font-size:1px;line-height:5px">&nbsp;</div>
        <div style="font-size:12px;padding-top:8px;color:%s;font-weight:%s">%s</div></td>
        """.formatted(
          color,
          i <= step ? color : "#69697a",
          i == step ? "bold" : "normal",
          labels[i]
        )
      );
    }
    return row.toString();
  }

  static OrderTemplate render(OrderMail.Notice n, String base) {
    int step = switch (n.stage()) {
      case "PLACED" -> 0;
      case "CONFIRMED" -> 1;
      case "COMPLETED" -> 2;
      default -> throw new IllegalArgumentException("Trạng thái không hợp lệ");
    };
    String title = new String[] {
      "Đã nhận đơn hàng",
      "Đơn hàng đã được xác nhận",
      "Đơn hàng đã hoàn tất",
    }[step];
    String intro = new String[] {
      "Cảm ơn bạn đã đặt hàng tại Anh Khôi. Chúng tôi sẽ kiểm tra đơn và gửi email khi xác nhận.",
      "Anh Khôi đã xác nhận đơn hàng của bạn. Hóa đơn PDF được đính kèm trong email này. Bạn cũng có thể tải lại từ lịch sử đơn hàng.",
      "Cảm ơn bạn đã mua sắm tại Anh Khôi. Bạn có thể xem lại đơn hàng và đánh giá sản phẩm trong tài khoản.",
    }[step];
    String number = "#" + n.id(),
      url = base + "/don/" + n.id();
    String date = DateTimeFormatter.ofPattern("HH:mm · dd/MM/yyyy")
      .withZone(ZoneId.of("Asia/Ho_Chi_Minh"))
      .format(n.created_at());
    String phone =
      "•••• ••• " +
      n.phone().replaceAll("\\D", "").replaceFirst("^.*(?=.{3}$)", "");
    String total = money(n.total()),
      color = step == 2 ? "#137457" : "#4936ce";
    StringBuilder lines = new StringBuilder(),
      plain = new StringBuilder();
    for (var item : n.items()) {
      String detail =
        item.sku() + " · " + item.quantity() + " × " + money(item.price());
      String amount = money(item.price() * item.quantity());
      plain
        .append(item.name())
        .append(" — ")
        .append(detail)
        .append(" = ")
        .append(amount)
        .append("\n");
      lines.append(
        """
        <tr><td style="padding:15px 10px 15px 0;border-bottom:1px solid #e8e8ef;overflow-wrap:anywhere">
        <b>%s</b><br><span style="color:#626278;font-size:13px;line-height:24px">%s</span></td>
        <td align="right" valign="top" style="padding:15px 0;border-bottom:1px solid #e8e8ef;font-weight:bold;white-space:nowrap">%s</td></tr>
        """.formatted(esc(item.name()), esc(detail), amount)
      );
    }
    if (n.resend_key() != null) {
      title = "Bản sao xác nhận đơn hàng";
      intro =
        "Anh Khôi gửi lại xác nhận đơn hàng và hóa đơn PDF theo yêu cầu. Đơn hàng của bạn không thay đổi. Hãy mở chi tiết đơn để xem trạng thái hiện tại.";
    }
    String subject = "Anh Khôi • " + title + " " + number;
    String text =
      subject +
      "\nĐặt lúc " +
      date +
      " (giờ Việt Nam)\n\n" +
      intro +
      "\n\n" +
      plain +
      "\nVận chuyển miễn phí\nTổng tiền COD: " +
      total +
      "\n\n" +
      n.recipient() +
      " · " +
      phone +
      "\n" +
      n.address() +
      "\n\nXem đơn hàng: " +
      url +
      "\nĐăng nhập bằng tài khoản đã đặt đơn để xem chi tiết.";
    String html = """
    <!doctype html><html lang="vi"><head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
    <style>@media only screen and (max-width:520px){.pad{padding:20px 16px!important}.outer{padding:10px 6px!important}.title{font-size:24px!important}.content{font-size:13px!important}.date{display:block!important;margin-top:5px}.total{font-size:18px!important}}</style>
    </head><body style="margin:0;background:#f4f4f8;font-family:Arial,sans-serif;color:#232332">
    <div style="display:none;max-height:0;overflow:hidden">%s · %s · Thanh toán khi nhận hàng</div>
    <table width="100%%" role="presentation" cellspacing="0" cellpadding="0" style="background:#f4f4f8"><tr><td class="outer" align="center" style="padding:26px 12px">
    <table role="presentation" width="100%%" cellspacing="0" cellpadding="0" style="max-width:620px;background:#ffffff;border-radius:22px;overflow:hidden;text-align:left;font-family:Arial,sans-serif">
    <tr><td class="pad" style="padding:24px 34px">
    <table role="presentation" width="100%%" cellspacing="0" cellpadding="0"><tr>
    <td style="font-weight:bold;font-size:26px;letter-spacing:-1.3px;color:#222232"><span style="background:#4936ce;color:#fff;padding:5px 8px;border-radius:11px;font-size:19px;vertical-align:2px">AK</span>&nbsp;Anh Khôi<span style="color:#4936ce">.</span></td>
    <td align="right" style="font-size:14px;font-weight:bold;color:#4936ce">%s</td></tr></table></td></tr>
    <tr><td class="pad" style="padding:26px 34px;background:%s">
    <div style="font-size:13px;color:#575774">Đặt lúc %s (giờ Việt Nam)</div>
    <h1 class="title" style="font-size:29px;letter-spacing:-1px;line-height:1.2;margin:10px 0;color:#22223a">%s</h1>
    <p style="font-size:15px;color:#44445c;line-height:1.55;margin:0 0 21px">%s</p>
    <table role="presentation" width="100%%" cellspacing="0" cellpadding="0"><tr>%s</tr></table>
    </td></tr>
    <tr><td class="pad" style="padding:27px 34px 30px">
    <h2 style="font-size:18px;margin:0 0 3px;letter-spacing:-.4px">Chi tiết đơn hàng</h2>
    <table class="content" width="100%%" cellspacing="0" cellpadding="0" style="font-size:15px;line-height:1.45;color:#232332">
    %s
    <tr><td style="padding:14px 0;color:#626278">Phí giao hàng</td><td align="right" style="color:#137457">Miễn phí</td></tr>
    <tr><td style="font-weight:bold">Tổng tiền COD</td><td class="total" align="right" style="color:#4936ce;font-size:22px;font-weight:bold;white-space:nowrap">%s</td></tr>
    </table>
    <div style="background:#f6f6f9;border-radius:15px;padding:17px 19px;margin:21px 0;font-size:14px;line-height:1.6;overflow-wrap:anywhere">
    <b>Thông tin nhận hàng</b><br>%s &nbsp;·&nbsp; %s<br><span style="color:#565669">%s</span></div>
    <a href="%s" style="display:block;text-align:center;background:%s;border-radius:30px;color:white;text-decoration:none;font-size:15px;font-weight:bold;padding:15px 10px">Xem đơn hàng %s &nbsp; →</a>
    <p style="font-size:12px;color:#6b6b7c;line-height:1.5;margin:12px 0 0;text-align:center">Đăng nhập bằng tài khoản đã đặt đơn để xem chi tiết.</p>
    </td></tr></table>
    <div style="color:#67677a;font-size:12px;text-align:center;padding:18px 6px;line-height:1.6">Anh Khôi &nbsp;·&nbsp; Thiết bị điện tử và gia dụng<br>Đây là email tự động về đơn hàng của bạn.</div>
    </td></tr></table></body></html>
    """.formatted(
      subject,
      total,
      number,
      step == 2 ? "#e6f7f1" : "#efedff",
      date,
      title,
      intro,
      n.resend_key() == null ? progress(step) : "<td style=\"font-size:13px;color:#4936ce;font-weight:bold\">Hóa đơn PDF đính kèm</td>",
      lines,
      total,
      esc(n.recipient()),
      phone,
      esc(n.address()),
      esc(url),
      color,
      number
    );
    return new OrderTemplate(subject, text, html);
  }
}
