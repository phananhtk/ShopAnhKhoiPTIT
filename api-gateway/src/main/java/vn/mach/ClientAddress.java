package vn.mach;

import io.netty.util.NetUtil;
import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.*;
import org.springframework.core.env.Environment;
import org.springframework.http.server.reactive.ServerHttpRequest;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
@EnableScheduling
class ClientAddress {
  private final boolean internal;
  private volatile Set<String> portals = Set.of();
  private volatile Set<String> lan = Set.of();

  ClientAddress(Environment env) {
    internal = env.matchesProfiles("internal");
  }

  // Docker DNS lookups run on the scheduler, never on a Netty request thread.
  @Scheduled(fixedDelay = 15000)
  void refresh() {
    portals = resolve(internal ? "admin-frontend" : "frontend");
    if (internal) lan = resolve("admin-lan");
  }

  private Set<String> resolve(String name) {
    var ips = new HashSet<String>();
    try {
      for (var addr : InetAddress.getAllByName(name)) ips.add(addr.getHostAddress());
    } catch (UnknownHostException ignored) {
      // No trusted proxy yet. Count the immediate peer instead.
    }
    return ips;
  }

  String of(ServerHttpRequest request) {
    var remote = request.getRemoteAddress();
    String peer = remote == null || remote.getAddress() == null
      ? "unknown" : remote.getAddress().getHostAddress();
    return client(peer, request.getHeaders().getFirst("X-Forwarded-For"), portals, lan);
  }

  static String client(String peer, String forwarded, Set<String> portals, Set<String> lan) {
    if (!portals.contains(peer) || forwarded == null) return peer;
    // Nginx appends its socket peer on the right. Only the optional mTLS
    // reverse proxy is allowed to supply one more hop.
    int comma = forwarded.lastIndexOf(',');
    String address = literal(forwarded.substring(comma+1), peer);
    if (comma >= 0 && lan.contains(address)) {
      return literal(forwarded.substring(0, comma), address);
    }
    return address;
  }

  private static String literal(String text, String fallback) {
    var addr = NetUtil.createInetAddressFromIpAddressString(text.trim());
    return addr == null ? fallback : addr.getHostAddress();
  }
}
