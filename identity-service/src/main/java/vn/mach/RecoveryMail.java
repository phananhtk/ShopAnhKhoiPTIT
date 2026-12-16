package vn.mach;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.scheduling.annotation.Async;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.stereotype.Component;
import org.springframework.transaction.event.TransactionalEventListener;

@Component
@EnableAsync
class RecoveryMail {

  record Message(String email, String code, boolean signup) {
    Message(String email, String code) {
      this(email, code, false);
    }

    @Override
    public String toString() {
      return "OTP mail";
    }
  }

  private final JavaMailSender sender;
  private final String from;

  RecoveryMail(
    JavaMailSender sender,
    @Value("${SMTP_FROM:no-reply@anhkhoi.test}") String from
  ) {
    this.sender = sender;
    this.from = from;
  }

  @Async
  @TransactionalEventListener
  public void deliver(Message event) {
    var mail = new SimpleMailMessage();
    mail.setFrom(from);
    mail.setTo(event.email());
    if (event.signup()) {
      mail.setSubject("Anh Khôi • Xác nhận đăng ký tài khoản");
      mail.setText(
        "Mã OTP đăng ký Anh Khôi của bạn là " +
          event.code() +
          "\n\nMã có hiệu lực 5 phút và chỉ dùng để tạo tài khoản. Không chia sẻ mã này với bất kỳ ai. Nếu bạn không đăng ký, hãy bỏ qua thư này.\n\nAnh Khôi"
      );
    } else if (event.code() == null) {
      mail.setSubject("Anh Khôi • Đã đặt lại mật khẩu");
      mail.setText(
        "Mật khẩu tài khoản Anh Khôi của bạn vừa được đặt lại. Nếu bạn không thực hiện thao tác này, hãy liên hệ bộ phận hỗ trợ của cửa hàng ngay."
      );
    } else {
      mail.setSubject("Anh Khôi • Mã xác thực đặt lại mật khẩu");
      mail.setText(
        "Mã OTP của bạn là " +
          event.code() +
          "\n\nMã có hiệu lực 5 phút và chỉ dùng một lần. Không chia sẻ mã này với bất kỳ ai.\nNếu bạn không yêu cầu đặt lại mật khẩu, hãy bỏ qua thư này.\n\nAnh Khôi"
      );
    }
    try {
      sender.send(mail);
    } catch (RuntimeException e) {
      System.getLogger("RecoveryMail").log(
        System.Logger.Level.ERROR,
        "Không gửi được email tài khoản. Kiểm tra SMTP. " +
          e.getClass().getSimpleName()
      );
    }
  }
}
