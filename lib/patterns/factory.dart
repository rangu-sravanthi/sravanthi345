import '../src/parking_spot.dart';
import '../src/vehicle.dart';
import '../src/enums.dart';

// Abstract Factory for ParkingSpot
abstract class ParkingSpotFactory {
  ParkingSpot createSpot(SpotType type, String id, bool isOccupied, Vehicle? parkedVehicle);
}

// Concrete Factory for ParkingSpot
class ConcreteParkingSpotFactory implements ParkingSpotFactory {
  @override
  ParkingSpot createSpot(SpotType type, String id, bool isOccupied, Vehicle? parkedVehicle) {
    switch (type) {
      case SpotType.motorcycle:
        return MotorcycleSpot(id, isOccupied, parkedVehicle);
      case SpotType.compact:
        return CompactSpot(id, isOccupied, parkedVehicle);
      case SpotType.large:
        return LargeSpot(id, isOccupied, parkedVehicle);
      case SpotType.handicapped:
        return HandicappedSpot(id, isOccupied, parkedVehicle);
      case SpotType.electric:
        return ElectricSpot(id, isOccupied, parkedVehicle);
      case SpotType.fourwheeler:
        return FourwheelerSpot(id, isOccupied, parkedVehicle);
      default:
        throw Exception("Unknown SpotType: $type");
    }
  }
}

// Abstract Factory for Vehicle
abstract class VehicleFactory {
  Vehicle createVehicle(String licensePlate, VehicleType type);
}

// Concrete Factory for Vehicle
class ConcreteVehicleFactory implements VehicleFactory {
  @override
  Vehicle createVehicle(String licensePlate, VehicleType type) {
    return Vehicle(licensePlate, type);
  }
}
