import 'parking_lot.dart';
import 'parking_floor.dart';
import 'parking_spot.dart';
import 'entrance_panel.dart';
import 'exit_panel.dart';
import 'parking_attendant.dart'; // Import for ParkingAttendant
import '../patterns/factory.dart'; // Import the Factory pattern
import 'enums.dart'; // Import for SpotType

class Admin {
  String name;
  final ParkingSpotFactory _parkingSpotFactory; // Add ParkingSpotFactory

  Admin(this.name) : _parkingSpotFactory = ConcreteParkingSpotFactory(); // Initialize with concrete factory

  void addFloor(ParkingLot parkingLot, ParkingFloor floor) {
    parkingLot.addFloor(floor);
    print("Admin $name: Added floor ${floor.floorNumber}");
  }

  void removeFloor(ParkingLot parkingLot, ParkingFloor floor) {
    parkingLot.removeFloor(floor);
    print("Admin $name: Removed floor ${floor.floorNumber}");
  }

  // Modified to use the factory pattern
  void addParkingSpot(ParkingFloor floor, SpotType type, String id) {
    ParkingSpot spot = _parkingSpotFactory.createSpot(type, id, false, null); // Create spot using factory
    floor.addSpot(spot);
    print("Admin $name: Added spot ${spot.id} (${spot.type.toString().split('.').last}) to floor ${floor.floorNumber}");
  }

  void removeParkingSpot(ParkingFloor floor, ParkingSpot spot) {
    floor.removeSpot(spot);
    print("Admin $name: Removed spot ${spot.id} from floor ${floor.floorNumber}");
  }

  void addEntrancePanel(ParkingLot parkingLot, EntrancePanel panel) {
    parkingLot.addEntrancePanel(panel);
    print("Admin $name: Added entrance panel ${panel.id}");
  }

  void addExitPanel(ParkingLot parkingLot, ExitPanel panel) {
    parkingLot.addExitPanel(panel);
    print("Admin $name: Added exit panel ${panel.id}");
  }

  void addAttendant(ParkingLot parkingLot, ParkingAttendant attendant) {
    parkingLot.addAttendant(attendant);
    print("Admin $name: Added attendant ${attendant.name}");
  }

  void removeAttendant(ParkingLot parkingLot, ParkingAttendant attendant) {
    parkingLot.removeAttendant(attendant);
    print("Admin $name: Removed attendant ${attendant.name}");
  }

  void changeParkingRate(ParkingLot parkingLot, double newRate) {
    parkingLot.setParkingRatePerMinute(newRate);
    print("Admin $name: sravanthi parking rate to \$$newRate per minute.");
  }

  void listAttendants(ParkingLot parkingLot) {
    if (parkingLot.getAttendants().isEmpty) {
      print("Admin $name: No attendants currently hired.");
      return;
    }
    print("Admin $name: Current Attendants:");
    parkingLot.getAttendants().forEach((attendant) {
      print("- ${attendant.name} (ID: ${attendant.id})");
    });
  }
}
