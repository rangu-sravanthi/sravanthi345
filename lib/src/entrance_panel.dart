import 'parking_lot.dart';
import 'ticket.dart';
import 'parking_spot.dart';
import 'vehicle.dart';
import '../patterns/factory.dart'; // Import the Factory pattern
import 'enums.dart'; // Import for VehicleType

class EntrancePanel {
  String id;
  ParkingLot parkingLot;
  static int _ticketCounter = 0; // Static counter for sequential ticket IDs
  VehicleFactory _vehicleFactory; // Add VehicleFactory

  EntrancePanel(this.id, this.parkingLot) : _vehicleFactory = ConcreteVehicleFactory(); // Initialize with concrete factory

  // Modified to use the factory pattern for vehicle creation
  Ticket? issueTicket(String licensePlate, VehicleType vehicleType, [ParkingSpot? specificSpot]) {
    Vehicle vehicle = _vehicleFactory.createVehicle(licensePlate, vehicleType);
    ParkingSpot? spot = specificSpot ?? parkingLot.findParkingSpot(vehicle);

    if (spot != null) {
      if (spot.assignVehicle(vehicle)) {
        _ticketCounter++;
        String ticketId = "T$_ticketCounter"; // Simplified ticket ID
        Ticket ticket = Ticket(ticketId, vehicle.licensePlate, DateTime.now(), spot);
        vehicle.ticket = ticket;
        parkingLot.activeTickets[ticket.id] = ticket;
        // parkingLot.displayAvailableSpots(); // Display Board now updates via Observer pattern
        return ticket;
      } else {
        print("EntrancePanel $id: Could not assign vehicle $licensePlate to spot ${spot.id}. Spot is occupied or incompatible.");
        return null;
      }
    }
    print("EntrancePanel $id: No parking spot available for vehicle $licensePlate.");
    return null;
  }
}
