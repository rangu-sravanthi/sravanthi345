import 'package:dart_application_1/src/parking_lot.dart';
import 'package:dart_application_1/src/admin.dart';
import 'package:dart_application_1/src/parking_floor.dart';
import 'package:dart_application_1/src/entrance_panel.dart';
import 'package:dart_application_1/src/vehicle.dart';
import 'package:dart_application_1/src/enums.dart';
import 'package:test/test.dart';

void main() {
  group('ParkingLot', () {
    test('Vehicle can park and get a ticket', () {
      var parkingLot = ParkingLot("Test Lot");
      var admin = Admin("Test Admin");
      var floor1 = ParkingFloor(1);
      admin.addFloor(parkingLot, floor1);
      admin.addParkingSpot(floor1, SpotType.motorcycle, "C1-1");

      var entrancePanel = EntrancePanel("ENT1", parkingLot);
      var car = Vehicle("TEST-1", VehicleType.car);

      expect(() => entrancePanel.issueTicket(car.licensePlate, car.type), returnsNormally);
      expect(car.ticket, isNotNull);
      expect(parkingLot.activeTickets.containsKey(car.ticket!.id), isTrue);
    });
  });
}
