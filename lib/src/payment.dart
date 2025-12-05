import 'enums.dart';
import 'ticket.dart';

class Payment {
  String id;
  Ticket ticket;
  double amount;
  DateTime paymentTime;
  PaymentType type;
  bool isSuccessful;

  Payment(this.id, this.ticket, this.amount, this.paymentTime, this.type,
      this.isSuccessful);
}
