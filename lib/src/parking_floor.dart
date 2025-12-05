import 'display_board.dart';
import 'parking_spot.dart';
import 'vehicle.dart';

class ParkingFloor {
  int floorNumber;
  List<ParkingSpot> spots;
  DisplayBoard displayBoard;

  ParkingFloor(this.floorNumber)
      : spots = [],
        displayBoard = DisplayBoard();

  void addSpot(ParkingSpot spot) {
    spot.floorNumber = floorNumber; // Set floor number for the spot
    spots.add(spot);
    displayBoard.addObservedSpot(spot); // Make the display board observe this spot
  }

  void removeSpot(ParkingSpot spot) {
    spots.remove(spot);
    spot.detach(displayBoard); // Detach observer when spot is removed
  }

  ParkingSpot? findSpot(Vehicle vehicle) {
    for (var spot in spots) {
      if (!spot.isOccupied && spot.canPark(vehicle)) {
        return spot;
      }
    }
    return null;
  }

  // _updateDisplayBoard is no longer needed as DisplayBoard directly takes the list of spots
  // void _updateDisplayBoard() {
  //   displayBoard.availableSpots.clear();
  //   for (var spot in spots) {
  //     if (!spot.isOccupied) {
  //       displayBoard.availableSpots.update(
  //           spot.type, (value) => value + 1,
  //           ifAbsent: () => 1);
  //     }
  //   }
  // }
}
