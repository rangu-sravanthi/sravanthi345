import 'enums.dart';
import 'ticket.dart';
import 'payment.dart';
import 'parking_lot.dart';

class ExitPanel {
  String id;
  ParkingLot parkingLot;

  ExitPanel(this.id, this.parkingLot);

  double calculateAmount(Ticket ticket) {
    // Simple calculation: $1 for every minute
    if (ticket.exitTime == null) {
      ticket.setExitTime(DateTime.now());
    }
    int minutes = ticket.exitTime!.difference(ticket.entryTime).inMinutes;
    return minutes * 1.0;
  }

  Payment processPayment(Ticket ticket, PaymentType type) {
    double amount = calculateAmount(ticket);
    ticket.setAmount(amount);
    // In a real system, this would interact with a payment gateway
    bool isSuccessful = true;
    Payment payment = Payment(
        "P-${DateTime.now().millisecondsSinceEpoch}",
        ticket,
        amount,
        DateTime.now(),
        type,
        isSuccessful);
    if (isSuccessful) {
      parkingLot.removeVehicle(ticket.vehicleLicensePlate);
    }
    return payment;
  }
}
