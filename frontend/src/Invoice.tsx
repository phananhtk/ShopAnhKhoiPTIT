import { useState, useRef, useEffect } from "react";
import {
  Download,
  LoaderCircle,
  FileText,
  Send,
  X,
  ChevronLeft,
  ChevronRight,
  Mail,
  ZoomIn,
  ZoomOut,
} from "lucide-react";
import { api, useShop, money } from "./api";

export function Invoice({ id }: { id: number }) {
  const { session } = useShop();
  const [busy, wait] = useState(false),
    [error, fail] = useState("");
  async function download() {
    if (!session || busy) return;
    wait(true);
    fail("");
    try {
      savePdf(await fetchPdf(id, session.token), id);
    } catch (e) {
      fail(
        e instanceof TypeError
          ? "Mất kết nối. Vui lòng thử lại."
          : (e as Error).message,
      );
    } finally {
      wait(false);
    }
  }
  return (
    <div className="invoice">
      <button
        className="link"
        type="button"
        onClick={download}
        disabled={busy}
        aria-label={"Tải hóa đơn PDF cho đơn #" + id}
      >
        {busy ? (
          <LoaderCircle size={16} className="animate-spin" />
        ) : (
          <Download size={16} />
        )}
        {busy ? "Đang tải…" : "Tải hóa đơn PDF"}
      </button>
      {error && <small role="alert">{error}</small>}
    </div>
  );
}

async function fetchPdf(
  id: number,
  token: string,
  admin = false,
  inline = false,
) {
  const response = await fetch(
    "/api/" +
      (admin ? "admin/" : "") +
      "orders/" +
      id +
      "/invoice" +
      (inline ? "?inline=true" : ""),
    {
      headers: { Authorization: "Bearer " + token },
      cache: "no-store",
    },
  );
  if (response.status === 401)
    throw new Error("Phiên đã hết hạn. Vui lòng đăng nhập lại.");
  if (
    !response.ok ||
    !response.headers.get("Content-Type")?.startsWith("application/pdf")
  )
    throw new Error("Chưa tải được hóa đơn. Vui lòng thử lại.");
  const blob = await response.blob();
  if ((await blob.slice(0, 5).text()) !== "%PDF-")
    throw new Error("Tệp PDF không hợp lệ.");

  return blob;
}
function savePdf(blob: Blob, id: number) {
  const url = URL.createObjectURL(blob);
  const link = document.createElement("a");
  link.href = url;
  link.download = "Anh-Khoi-" + id + ".pdf";
  document.body.appendChild(link);
  link.click();
  link.remove();
  window.setTimeout(() => URL.revokeObjectURL(url), 30000);
}
type Delivery = {
  key: string;
  result: "PENDING" | "SENT" | "FAILED" | "SKIPPED";
  finished_at?: string;
};
type Target = { email: string; fingerprint: string; allowed: boolean };
type AdminProps = {
  id: number;
  stage: string;
  total: number;
  recipient: string;
  lastKey?: string;
};
type PdfDoc = import("pdfjs-dist").PDFDocumentProxy;

function Viewer({ file }: { file: Blob }) {
  const canvas = useRef<HTMLCanvasElement>(null);
  const [doc, ready] = useState<PdfDoc>(),
    [page, turn] = useState(1),
    [zoom, scale] = useState(100),
    [error, fail] = useState(false);
  useEffect(() => {
    let live = true;
    let loading: import("pdfjs-dist").PDFDocumentLoadingTask | undefined;
    async function open() {
      const [lib, worker, data] = await Promise.all([
        import("pdfjs-dist"),
        import("pdfjs-dist/build/pdf.worker.min.mjs?url"),
        file.arrayBuffer(),
      ]);
      if (!live) return;
      lib.GlobalWorkerOptions.workerSrc = worker.default;
      loading = lib.getDocument({ data, isEvalSupported: false });
      const pdf = await loading.promise;
      if (live) ready(pdf);
    }
    open().catch(() => live && fail(true));
    return () => {
      live = false;
      void loading?.destroy();
    };
  }, [file]);
  useEffect(() => {
    if (!doc) return;
    let live = true;
    let job: import("pdfjs-dist").RenderTask | undefined;
    doc
      .getPage(page)
      .then((p) => {
        if (!live || !canvas.current) return;
        const viewport = p.getViewport({ scale: 2.5 });
        const el = canvas.current;
        el.width = viewport.width;
        el.height = viewport.height;
        el.parentElement?.scrollTo(0, 0);
        job = p.render({ canvas: el, viewport });
        return job.promise;
      })
      .catch(() => live && fail(true));
    return () => {
      live = false;
      job?.cancel();
    };
  }, [doc, page]);
  if (error)
    return (
      <p role="alert">
        Chưa xem được trực tiếp. Bạn có thể tải PDF xuống để mở.
      </p>
    );
  return (
    <>
      <div className="pdfnav">
        <button
          aria-label="Trang hóa đơn trước"
          disabled={page <= 1}
          onClick={() => turn(page - 1)}
        >
          <ChevronLeft />
        </button>
        <b>
          {page} / {doc?.numPages ?? "…"}
        </b>
        <button
          aria-label="Trang hóa đơn sau"
          disabled={!doc || page >= doc.numPages}
          onClick={() => turn(page + 1)}
        >
          <ChevronRight />
        </button>
        <button
          aria-label="Thu nhỏ"
          disabled={zoom === 100}
          onClick={() => scale(zoom - 25)}
        >
          <ZoomOut />
        </button>
        {zoom}%
        <button
          aria-label="Phóng to"
          disabled={zoom >= 200}
          onClick={() => scale(zoom + 25)}
        >
          <ZoomIn />
        </button>
      </div>
      <div className="pdfpaper">
        {!doc && <p>Đang mở PDF…</p>}
        <canvas
          ref={canvas}
          style={{ width: zoom + "%" }}
          aria-label={"Hóa đơn trang " + page}
        />
      </div>
    </>
  );
}

const labels = {
  PENDING: "Đang gửi lại",
  SENT: "Đã gửi lại",
  FAILED: "Gửi lại thất bại",
  SKIPPED: "Đã bỏ qua vì email thay đổi hoặc là địa chỉ demo",
};
export function AdminInvoice({
  id,
  stage,
  recipient,
  total,
  lastKey,
}: AdminProps) {
  const { session } = useShop();
  const modal = useRef<HTMLDialogElement>(null);
  const [mode, show] = useState<"pdf" | "send" | null>(null);
  const [file, setFile] = useState<Blob>(),
    [target, setTarget] = useState<Target>(),
    [error, fail] = useState("");
  const [busy, wait] = useState(false),
    [key, setKey] = useState(lastKey),
    [delivery, update] = useState<Delivery>();
  const attempt = useRef("");
  const path = "admin/orders/" + id + "/invoice";
  useEffect(() => {
    if (!key) return;
    let live = true,
      timer: number | undefined;
    async function check() {
      try {
        const data: Delivery = await api(path + "/resend/" + key);
        if (!live) return;
        update(data);
        if (data.result === "PENDING") timer = window.setTimeout(check, 3000);
      } catch {
        if (live) fail("Chưa lấy được trạng thái thư. Hãy cập nhật danh sách.");
      }
    }
    void check();
    return () => {
      live = false;
      clearTimeout(timer);
    };
  }, [key, path]);
  function close() {
    modal.current?.close();
    show(null);
    setFile(undefined);
    setTarget(undefined);
    fail("");
  }
  async function open(action: "pdf" | "download" | "send") {
    if (!session || busy) return;
    fail("");
    wait(true);
    if (action !== "download") {
      setFile(undefined);
      setTarget(undefined);
      show(action);
      modal.current?.showModal();
    }
    try {
      if (action === "send") {
        attempt.current = crypto.randomUUID();
        setTarget(await api(path + "/recipient"));
      } else {
        const data = await fetchPdf(id, session.token, true, action === "pdf");
        if (action === "pdf") setFile(data);
        else savePdf(data, id);
      }
    } catch (e) {
      fail((e as Error).message);
    } finally {
      wait(false);
    }
  }
  async function resend() {
    if (!target?.allowed || busy) return;
    wait(true);
    fail("");
    try {
      const result: Delivery = await api(
        path + "/resend",
        "POST",
        { fingerprint: target.fingerprint },
        attempt.current,
      );
      setKey(result.key);
      update(result);
      close();
    } catch (e) {
      fail((e as Error).message);
    } finally {
      wait(false);
    }
  }
  const pending = delivery?.result === "PENDING";
  const placed = stage === "PLACED";
  return (
    <div className="admininvoice">
      <div className="invoiceactions">
        <button disabled={busy} onClick={() => open("pdf")}>
          <FileText />
          Xem hóa đơn
        </button>
        <button disabled={busy} onClick={() => open("download")}>
          <Download />
          Tải PDF
        </button>
        <button
          disabled={placed || pending || busy}
          title={placed ? "Cần xác nhận đơn trước khi gửi lại" : undefined}
          onClick={() => open("send")}
        >
          <Mail />
          Gửi lại email
        </button>
      </div>
      {placed && <small>Gửi lại sau khi xác nhận đơn</small>}
      {delivery && (
        <small role="status" className={"delivery-" + delivery.result}>
          {labels[delivery.result]}
          {delivery.finished_at &&
            " · " + new Date(delivery.finished_at).toLocaleString("vi-VN")}
        </small>
      )}
      {!mode && error && <small role="alert">{error}</small>}
      <dialog
        className={"invoicedialog " + (mode === "pdf" ? "pdfbox" : "sendbox")}
        ref={modal}
        aria-label={mode === "pdf" ? "Xem hóa đơn" : "Gửi lại email"}
        onCancel={(e) => {
          e.preventDefault();
          close();
        }}
      >
        <div className="invoicehead">
          <h3>
            {mode === "pdf" ? "Hóa đơn" : "Gửi lại xác nhận đơn"} #{id}
          </h3>
          <button aria-label="Đóng" onClick={close}>
            <X size={19} />
          </button>
        </div>
        {mode === "pdf" && file && <Viewer file={file} />}
        {mode === "send" && target && (
          <div className="sendinfo">
            <div>
              <small>Địa chỉ email của khách</small>
              <b>{target.email}</b>
            </div>
            <p>
              {recipient} · {money(total)}
            </p>
            <div className="attachment">
              <FileText size={19} />
              Anh-Khoi-{id}.pdf
            </div>
            <p>
              {target.allowed
                ? "Khách sẽ nhận bản sao email xác nhận kèm hóa đơn PDF. Trạng thái đơn hàng được giữ nguyên."
                : "Địa chỉ demo không nhận email qua Gmail."}
            </p>
          </div>
        )}
        {busy && !target && <p className="invoiceload">Đang tải…</p>}
        {mode && error && <p role="alert">{error}</p>}
        <div className="invoicefoot">
          <button onClick={close}>{mode === "pdf" ? "Đóng lại" : "Hủy"}</button>
          {mode === "pdf" && file && (
            <button className="btn" onClick={() => savePdf(file, id)}>
              <Download size={16} />
              Tải PDF
            </button>
          )}
          {mode === "send" && (
            <button
              className="btn"
              disabled={!target?.allowed || busy}
              onClick={resend}
            >
              <Send size={16} />
              {busy ? "Đang xử lý…" : "Xác nhận gửi"}
            </button>
          )}
        </div>
      </dialog>
    </div>
  );
}
