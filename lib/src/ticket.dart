import 'parking_spot.dart';

class Ticket {
  String id;
  String vehicleLicensePlate;
  DateTime entryTime;
  DateTime? exitTime;
  double amount;
  ParkingSpot spot;

  Ticket(this.id, this.vehicleLicensePlate, this.entryTime, this.spot,
      {this.exitTime, this.amount = 0.0});

  void setExitTime(DateTime time) {
    exitTime = time;
  }

  void setAmount(double val) {
    amount = val;
  }
}
