package vn.mach;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@SpringBootApplication
@org.springframework.cloud.config.server.EnableConfigServer
public class App {

  public static void main(String[] args) {
    SpringApplication.run(App.class, args);
  }
}
