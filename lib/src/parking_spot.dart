import 'enums.dart';
import 'vehicle.dart';
import '../patterns/observer.dart'; // Import the Observer pattern

abstract class ParkingSpot extends Subject<ParkingSpot> {
  String id;
  SpotType type;
  bool isOccupied;
  Vehicle? parkedVehicle;
  int _floorNumber; // Private property

  ParkingSpot(this.id, this.type, this.isOccupied, this.parkedVehicle) : _floorNumber = 0;

  int get floorNumber => _floorNumber;
  set floorNumber(int number) => _floorNumber = number;

  bool assignVehicle(Vehicle vehicle) {
    if (!isOccupied && canPark(vehicle)) {
      parkedVehicle = vehicle;
      isOccupied = true;
      notifyObservers(); // Notify observers when status changes
      return true;
    }
    return false;
  }

  bool removeVehicle() {
    if (isOccupied) {
      parkedVehicle = null;
      isOccupied = false;
      notifyObservers(); // Notify observers when status changes
      return true;
    }
    return false;
  }

  bool canPark(Vehicle vehicle);
}



class MotorcycleSpot extends ParkingSpot {
  MotorcycleSpot(String id, bool isOccupied, Vehicle? parkedVehicle)
      : super(id, SpotType.motorcycle, isOccupied, parkedVehicle);

  @override
  bool canPark(Vehicle vehicle) {
    return vehicle.type == VehicleType.motorcycle;
  }
}

class CompactSpot extends ParkingSpot {
  CompactSpot(String id, bool isOccupied, Vehicle? parkedVehicle)
      : super(id, SpotType.compact, isOccupied, parkedVehicle);

  @override
  bool canPark(Vehicle vehicle) {
    return vehicle.type == VehicleType.car ||
           vehicle.type == VehicleType.motorcycle;
  }
}

class LargeSpot extends ParkingSpot {
  LargeSpot(String id, bool isOccupied, Vehicle? parkedVehicle)
      : super(id, SpotType.large, isOccupied, parkedVehicle);

  @override
  bool canPark(Vehicle vehicle) {
    return vehicle.type == VehicleType.car ||
           vehicle.type == VehicleType.truck ||
           vehicle.type == VehicleType.van;
  }
}

class HandicappedSpot extends ParkingSpot {
  HandicappedSpot(String id, bool isOccupied, Vehicle? parkedVehicle)
      : super(id, SpotType.handicapped, isOccupied, parkedVehicle);

  @override
  bool canPark(Vehicle vehicle) {
    return vehicle.type == VehicleType.handicapped;
  }
}

class ElectricSpot extends ParkingSpot {
  ElectricSpot(String id, bool isOccupied, Vehicle? parkedVehicle)
      : super(id, SpotType.electric, isOccupied, parkedVehicle);

  @override
  bool canPark(Vehicle vehicle) {
    return vehicle.type == VehicleType.electric;
  }
}

class FourwheelerSpot extends ParkingSpot {
  FourwheelerSpot(String id, bool isOccupied, Vehicle? parkedVehicle)
      : super(id, SpotType.fourwheeler, isOccupied, parkedVehicle);

  @override
  bool canPark(Vehicle vehicle) {
    return vehicle.type == VehicleType.car ||
           vehicle.type == VehicleType.truck ||
           vehicle.type == VehicleType.van;
  }
}


