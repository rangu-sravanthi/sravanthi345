import 'enums.dart';
import 'vehicle.dart';
import 'entrance_panel.dart';
import 'exit_panel.dart';
import 'ticket.dart';
import 'payment.dart';

class Customer {
  String name;
  Vehicle vehicle;

  Customer(this.name, this.vehicle);

  void parkVehicle(EntrancePanel entrancePanel) {
    try {
      // Modified to use the new issueTicket method signature
      Ticket? ticket = entrancePanel.issueTicket(vehicle.licensePlate, vehicle.type);
      if (ticket != null) {
        print("Customer $name: Parked vehicle ${vehicle.licensePlate}. Ticket ID: ${ticket.id}");
      } else {
        print("Customer $name: Failed to park vehicle ${vehicle.licensePlate}. No spot available or vehicle incompatible.");
      }
    } catch (e) {
      print("Customer $name: Failed to park vehicle ${vehicle.licensePlate}. $e");
    }
  }

  void exitParking(ExitPanel exitPanel, Ticket ticket, PaymentType paymentType) {
    Payment payment = exitPanel.processPayment(ticket, paymentType);
    if (payment.isSuccessful) {
      print("Customer $name: Exited parking with vehicle ${vehicle.licensePlate}. Paid \$${payment.amount.toStringAsFixed(2)} via ${paymentType.toString().split('.').last}.");
    } else {
      print("Customer $name: Payment failed for vehicle ${vehicle.licensePlate}.");
    }
  }
}
