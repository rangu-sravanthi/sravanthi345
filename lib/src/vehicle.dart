import 'enums.dart';
import 'ticket.dart';

class Vehicle {
  String licensePlate;
  VehicleType type;
  Ticket? ticket;

  Vehicle(this.licensePlate, this.type);
}
