import 'parking_spot.dart' as parking;
import '../patterns/observer.dart';

class DisplayBoard implements Observer<parking.ParkingSpot> {
  // For simplicity, DisplayBoard will now maintain a list of all spots it observes
  // and refresh its display when any observed spot changes.
  final List<parking.ParkingSpot> _observedSpots = [];

  DisplayBoard();

  void addObservedSpot(parking.ParkingSpot spot) {
    _observedSpots.add(spot);
    spot.attach(this); // Attach itself as an observer to the spot
  }

  @override
  void update(parking.ParkingSpot spot) {
    // When a spot updates, we refresh the entire display for simplicity.
    // In a more complex system, you might update only the specific spot's status.
    print("\n--- Display Board Update for Spot ${spot.id} ---");
    showAllObservedSpots();
    print("----------------------------------");
  }

  void showAllObservedSpots() {
    if (_observedSpots.isEmpty) {
      print("No spots are being observed by this display board.");
      return;
    }
    
    // Group spots by floor for better display
    Map<int, List<parking.ParkingSpot>> spotsByFloor = {};
    for (var spot in _observedSpots) {
      spotsByFloor.putIfAbsent(spot.floorNumber, () => []).add(spot);
    }

    for (var floorNumber in spotsByFloor.keys.toList()..sort()) {
      print("Floor $floorNumber:");
      var availableOnFloor = spotsByFloor[floorNumber]!.where((spot) => !spot.isOccupied).toList();
      if (availableOnFloor.isEmpty) {
        print("  No spots available.");
      } else {
        for (var spot in availableOnFloor) {
          print("  Spot: ${spot.id} (SpotType.${spot.type.toString().split('.').last})");
        }
      }
    }
  }

  void show(List<parking.ParkingSpot> floorSpots) {
    // This method is kept for now but will be deprecated as update drives the display
    var available = floorSpots.where((spot) => !spot.isOccupied).toList();
    if (available.isEmpty) {
      print("No spots available on this floor.");
      return;
    }
    for (var spot in available) {
      print("Spot: ${spot.id} (SpotType.${spot.type.toString().split('.').last} on Floor${spot.floorNumber})"); // Assuming floorNumber can be accessed from spot
    }
  }
}
