"""Build an offline comparison from the four recorded k6 summaries."""
import json
from pathlib import Path
import sys

folder = Path(sys.argv[1] if len(sys.argv)>1 else "docs/performance")
runs = {}
names = ["before","after","opensearch","postgresql"]
if (folder/"repeat.json").is_file():
    names.append("repeat")
for name in names:
    summary = json.loads((folder/(name+".json")).read_text())
    runs[name] = summary["metrics"]
    assert runs[name]["checks"]["rate"] == 1, name
    assert runs[name]["http_req_failed"]["rate"] == 0, name

page = """<!doctype html>
<html lang="vi"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Anh Khôi · Kết quả kiểm thử tải</title>
<style>
*{box-sizing:border-box}body{margin:0;color:#172a46;background:#eff4fa;font:16px/1.55 system-ui,sans-serif}
main{max-width:1060px;margin:auto;padding:32px 18px}header{background:#102e63;color:white;border-radius:18px;padding:26px 32px}
header small{letter-spacing:.14em;color:#a2e3fe;font-weight:700}h1{font-size:clamp(25px,4vw,38px);line-height:1.2;margin:12px 0}
h2{font-size:21px;margin:0}p{margin:8px 0}section{padding:24px;background:white;border:1px solid #d7e1ed;border-radius:16px;margin:18px 0}
nav,.flex{display:flex;gap:8px;align-items:center;flex-wrap:wrap;justify-content:space-between}
button{font:inherit;color:#2554a6;border:0;cursor:pointer;padding:7px 14px;border-radius:8px;background:#edf3ff}
button[aria-pressed=true]{background:#1b56bb;color:white}
.grid{display:grid;grid-template-columns:repeat(3,1fr);gap:15px;margin-top:20px}
.grid b{font-size:clamp(18px,3vw,30px);display:block;font-variant-numeric:tabular-nums}
label{font-size:14px;color:#4e617c}.line{display:grid;grid-template-columns:150px minmax(50px,1fr) 86px;align-items:center;gap:10px;font-size:14px}
.line span:last-child{text-align:right;font-variant-numeric:tabular-nums}.pair{margin-top:15px}
i{display:inline-block;vertical-align:middle;background:#9fb4d5;border-radius:4px;height:10px;min-width:10px}
.alternate{background:#067f84}.legend{font-size:14px;color:#445676;margin:15px 0}
table{width:100%;text-align:right;font-variant-numeric:tabular-nums;border-collapse:collapse}td,th{padding:10px 6px;border-bottom:1px solid #e2e8f0}th:first-child,td:first-child{text-align:left}
.scroll{overflow:auto}footer{color:#435773;font-size:14px}
@media(max-width:600px){section,header{padding:16px}.line{grid-template-columns:100px 1fr 76px;font-size:12px}.grid{grid-template-columns:1fr}.grid b{display:inline;margin-left:8px}table{font-size:13px}}
</style>
<main><header><small>ANH KHÔI &nbsp; / &nbsp; K6 &nbsp; · &nbsp; DỮ LIỆU CỤC BỘ</small>
<h1>Hiệu năng API cửa hàng</h1><p>Qua Public Gateway · Tối đa 10 người dùng ảo · Chỉ đọc dữ liệu</p>
<div class="grid" id="summary"></div></header>
<section><div class="flex"><h2>Độ trễ theo API</h2><nav id="modes"></nav></div>
<div class="legend"><i></i> Trước Resilience4j &nbsp; <i class="alternate"></i> Sau Resilience4j &nbsp; · &nbsp; Đơn vị ms, càng thấp càng tốt</div>
<div id="chart"></div></section>
<section><h2>Tổng hợp kịch bản hỗn hợp</h2><div class="scroll"><table id="mixed"></table></div>
<p>Các lượt chạy độc lập, nghỉ 200 ms sau mỗi yêu cầu. Tổng HTTP gồm 5 yêu cầu làm nóng. Số kiểm tra nội dung chỉ tính phần tạo tải.</p></section>
<section><h2>Tìm kiếm khi dịch vụ gián đoạn</h2><div class="scroll"><table id="search"></table></div>
<p>Cùng từ khóa Xiaomi, 4 người dùng ảo trong 15 giây mỗi lượt. Khi Search Service dừng, Catalog chuyển sang PostgreSQL. Phép thử chỉ so sánh truy vấn chính xác trên dữ liệu mẫu.</p></section>
<footer>Đo trên Docker cục bộ, có bật quan sát hệ thống. Các số liệu không xác định công suất tối đa. Các lần chạy này không đủ để quy mọi chênh lệch cho Circuit Breaker.</footer></main>
<script>
const data=DATA;
const el=id=>document.getElementById(id), num=n=>n.toLocaleString("vi-VN",{maximumFractionDigits:2,minimumFractionDigits:2});
const after=data.after;
el("summary").innerHTML=[["HTTP sau tích hợp",after.http_reqs.count],["Yêu cầu mỗi giây",num(after.http_reqs.rate)],["Tỷ lệ lỗi HTTP",num(100*after.http_req_failed.rate)+"%"]].map(([a,b])=>'<div>'+a+'<b>'+b+'</b></div>').join('');
const labels={home:"Trang chủ",category:"Danh mục",detail:"Chi tiết",facets:"Bộ lọc · Redis",direct:"Bộ lọc · SQL",search:"Tìm kiếm",stock:"Tồn kho"};
const mode={med:"Trung vị","p(95)":"p95","p(99)":"p99"};
function draw(m){
const values=Object.keys(labels).map(k=>[data.before,data.after].map(d=>d["latency_"+k][m]));
const max=Math.max(...values.flat());
el("chart").innerHTML=values.map((v,i)=>'<div class="pair">'+v.map((n,j)=>'<div class="line"><span>'+(j?"":Object.values(labels)[i])+'</span><i class="'+(j?"alternate":"")+'" style="width:'+100*n/max+'%"></i><span>'+num(n)+'</span></div>').join("")+'</div>').join("");
for (const b of el("modes").children)b.setAttribute("aria-pressed",b.dataset.key===m);
}
for(const [key,text] of Object.entries(mode)){const b=document.createElement("button");b.textContent=text;b.dataset.key=key;b.onclick=()=>draw(key);el("modes").append(b)}
draw("p(95)");
function table(id,rows,metric){
el(id).innerHTML='<tr><th>Kịch bản</th><th>HTTP</th><th>Kiểm tra đạt</th><th>HTTP/s</th><th>p50 (ms)</th><th>p95 (ms)</th><th>p99 (ms)</th></tr>'+Object.entries(rows).map(([key,name])=>{const d=data[key];return "<tr>"+[name,d.http_reqs.count,d.checks.passes,num(d.http_reqs.rate),...Object.keys(mode).map(k=>num(d[metric][k]))].map(v=>"<td>"+v+"</td>").join("")+"</tr>"}).join("");
}
table("mixed",{before:"Trước",after:"Sau",...(data.repeat ? {repeat:"Đo lại sau tích hợp"} : {})},"http_req_duration");
table("search",{opensearch:"OpenSearch",postgresql:"PostgreSQL"},"latency_search");
</script></html>"""
(folder/"index.html").write_text(page.replace("=DATA;", "="+json.dumps(runs, allow_nan=False)+";"))
