import 'customer.dart';

class ParkingAttendant {
  String id;
  String name;

  ParkingAttendant(this.id, this.name);

  void assistCustomer(Customer customer) {
    print("Parking Attendant $name: Assisting customer ${customer.name}.");
  }
}
