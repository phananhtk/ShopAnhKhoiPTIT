package vn.mach;

import java.util.*;
import java.util.concurrent.TimeUnit;
import org.springframework.amqp.core.*;
import org.springframework.amqp.rabbit.annotation.*;
import org.springframework.amqp.rabbit.connection.CorrelationData;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.context.annotation.Bean;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
class Events {
  private final JdbcTemplate db;
  private final RabbitTemplate rabbit;

  Events(JdbcTemplate db, RabbitTemplate rabbit) {
    this.db = db;
    this.rabbit = rabbit;
  }

  @Bean
  Declarables queues() {
    return new Declarables(QueueBuilder.durable("ak.order").build(),
      QueueBuilder.durable("ak.stock").build(), QueueBuilder.durable("ak.mail").build());
  }

  record Ticket(long id, String kind, String parent) {}

  // The lease covers delivery through consumer commit, including a lost broker ACK.
  // PostgreSQL remains the recovery source if the queue disappears.
  @Scheduled(fixedDelay = 750, initialDelay = 2000)
  void publish() {
    var tickets = db.query("""
      update event_outbox set dispatch_at=now()+interval '30 seconds',attempts=attempts+1
      where id in (select id from event_outbox where dispatch_at<=now()
        order by dispatch_at,id limit 100 for update skip locked)
      returning id,kind,traceparent
      """, (rs,n) -> new Ticket(rs.getLong(1),rs.getString(2),rs.getString(3)));
    tickets.addAll(db.query("""
      update order_mail set dispatch_at=now()+interval '30 seconds'
      where id in (
        select m.id from order_mail m where m.result is null
        and m.available_at<=now() and m.dispatch_at<=now()
        and not exists (select 1 from order_mail older where older.order_id=m.order_id
          and older.id<m.id and older.result is null)
        order by m.dispatch_at,m.id limit 25 for update skip locked
      ) returning id,traceparent
      """, (rs,n) -> new Ticket(rs.getLong(1),"mail",rs.getString(2))));
    if (tickets.isEmpty()) return;
    try {
      var receipts = new ArrayList<CorrelationData>();
      for (var t : tickets) {
        var receipt = new CorrelationData();
        try (var ignored = TraceLink.restore(t.parent())) {
          rabbit.convertAndSend("", "ak." + t.kind(), Long.toString(t.id()), message -> {
            message.getMessageProperties().setDeliveryMode(MessageDeliveryMode.PERSISTENT);
            return message;
          }, receipt);
        }
        receipts.add(receipt);
      }
      for (var receipt : receipts) {
        if (!receipt.getFuture().get(4,TimeUnit.SECONDS).ack() || receipt.getReturned()!=null)
          throw new IllegalStateException("Broker did not route event");
      }
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
    } catch (Exception e) {
      System.getLogger("Events").log(System.Logger.Level.WARNING,
        "Broker delivery unconfirmed, retry after lease: " + e.getClass().getSimpleName());
    }
  }

  // Removing the ticket and writing its projection commit or roll back together.
  @RabbitListener(queues="ak.order")
  @Transactional
  public void order(String id) {
    db.update("""
      with e as (delete from event_outbox where id=? and kind='order' returning *)
      insert into order_history(event_id,order_id,stage,occurred_at)
      select id,entity_id,stage,occurred_at from e
      """, Long.parseLong(id));
  }

  @RabbitListener(queues="ak.stock")
  @Transactional
  public void stock(String id) {
    db.update("""
      with e as (delete from event_outbox where id=? and kind='stock' returning *)
      insert into stock_movements(event_id,product_id,before_qty,after_qty,occurred_at)
      select id,entity_id,before_qty,after_qty,occurred_at from e
      """, Long.parseLong(id));
  }
}
