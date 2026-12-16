package vn.mach;

import static java.nio.charset.StandardCharsets.UTF_8;

import java.nio.ByteBuffer;
import java.security.*;
import java.util.*;
import javax.crypto.*;
import javax.crypto.spec.*;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

@Component
final class Totp {
  private final SecureRandom random = new SecureRandom();
  private final SecretKeySpec key;

  Totp(@Value("${MFA_KEY}") String encoded) {
    byte[] bytes = Base64.getDecoder().decode(encoded);
    if (bytes.length != 32) throw new IllegalArgumentException("MFA_KEY must encode 32 bytes");
    key = new SecretKeySpec(bytes, "AES");
  }

  byte[] random(int length) {
    var bytes = new byte[length];
    random.nextBytes(bytes);
    return bytes;
  }

  static String hash(String value) {
    try {
      return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(value.getBytes(UTF_8)));
    } catch (GeneralSecurityException e) { throw new IllegalStateException(e); }
  }

  byte[] crypt(long id, byte[] input, boolean encrypt) {
    try {
      var cipher = Cipher.getInstance("AES/GCM/NoPadding");
      byte[] nonce = encrypt ? random(12) : Arrays.copyOf(input,12);
      cipher.init(encrypt ? Cipher.ENCRYPT_MODE : Cipher.DECRYPT_MODE, key, new GCMParameterSpec(128,nonce));
      cipher.updateAAD(Long.toString(id).getBytes(UTF_8));
      if (!encrypt) return cipher.doFinal(input,12,input.length-12);
      byte[] payload = cipher.doFinal(input);
      return ByteBuffer.allocate(12+payload.length).put(nonce).put(payload).array();
    } catch (GeneralSecurityException e) { throw new IllegalStateException(e); }
  }

  // 20 bytes = 32 Base32 characters, no padding.
  static String base32(byte[] secret) {
    StringBuilder result = new StringBuilder();
    int buffer=0, bits=0;
    for (byte b:secret) {
      buffer=(buffer<<8)|(b&255);
      bits+=8;
      while (bits>=5) {
        bits-=5;
        result.append("ABCDEFGHIJKLMNOPQRSTUVWXYZ234567".charAt((buffer>>>bits)&31));
      }
    }
    return result.toString();
  }

  static boolean matches(byte[] secret, long step, String code) {
    try {
      Mac mac=Mac.getInstance("HmacSHA1");
      mac.init(new SecretKeySpec(secret,"HmacSHA1"));
      byte[] h=mac.doFinal(ByteBuffer.allocate(8).putLong(step).array());
      int offset=h[h.length-1]&15;
      int n=ByteBuffer.wrap(h,offset,4).getInt() & 0x7fffffff;
      String expected=String.format(Locale.ROOT,"%06d",n%1000000);
      return MessageDigest.isEqual(expected.getBytes(UTF_8),code.getBytes(UTF_8));
    } catch (GeneralSecurityException e) { throw new IllegalStateException(e); }
  }
}
