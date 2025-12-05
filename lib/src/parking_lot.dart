import 'dart:collection';
import 'parking_floor.dart';
import 'entrance_panel.dart';
import 'exit_panel.dart';
import 'ticket.dart';
import 'parking_spot.dart';
import 'vehicle.dart';
import 'parking_attendant.dart' as parking;
import '../patterns/singleton.dart'; // Import the generic Singleton class

class ParkingLot {
  String name;
  List<ParkingFloor> floors;
  List<EntrancePanel> entrancePanels;
  List<ExitPanel> exitPanels;
  HashMap<String, Ticket> activeTickets;
  List<parking.ParkingAttendant> attendants;
  double parkingRatePerMinute; // New property for parking rate

  // Private constructor for internal use by the Singleton pattern
  ParkingLot._internal(this.name)
      : floors = [],
        entrancePanels = [],
        exitPanels = [],
        activeTickets = HashMap<String, Ticket>(),
        attendants = [],
        parkingRatePerMinute = 1.0; // Default rate $1.00 per minute

  // Factory constructor to provide the singleton instance
  factory ParkingLot([String name = "My Awesome Parking Lot"]) {
    return Singleton.getInstance<ParkingLot>(() => ParkingLot._internal(name));
  }

  void addFloor(ParkingFloor floor) {
    floors.add(floor);
  }

  void removeFloor(ParkingFloor floor) {
    floors.removeWhere((f) => f.floorNumber == floor.floorNumber);
  }

  void addAttendant(parking.ParkingAttendant attendant) {
    attendants.add(attendant);
  }

  void removeAttendant(parking.ParkingAttendant attendant) {
    attendants.removeWhere((a) => a.id == attendant.id);
  }

  void setParkingRatePerMinute(double rate) {
    parkingRatePerMinute = rate;
  }

  List<parking.ParkingAttendant> getAttendants() {
    return attendants;
  }

  void addEntrancePanel(EntrancePanel panel) {
    entrancePanels.add(panel);
  }

  void addExitPanel(ExitPanel panel) {
    exitPanels.add(panel);
  }

  ParkingSpot? findParkingSpot(Vehicle vehicle) {
    for (var floor in floors) {
      ParkingSpot? spot = floor.findSpot(vehicle);
      if (spot != null) {
        return spot;
      }
    }
    return null;
  }

  void removeVehicle(String licensePlate) {
    Ticket? ticketToRemove;
    activeTickets.forEach((key, ticket) {
      if (ticket.vehicleLicensePlate == licensePlate) {
        ticketToRemove = ticket;
      }
    });

    if (ticketToRemove != null) {
      ticketToRemove!.spot.removeVehicle();
      activeTickets.remove(ticketToRemove!.id);
      // displayAvailableSpots(); // Removed as DisplayBoard now updates via Observer pattern
    }
  }

  void displayAvailableSpots() {
    print("\n--- Parking Lot Status ---");
    for (var floor in floors) {
      print("Floor ${floor.floorNumber}:");
      floor.displayBoard.showAllObservedSpots(); // Use the observer pattern method
    }
    print("-------------------------");
  }
}
