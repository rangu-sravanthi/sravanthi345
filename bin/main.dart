import 'dart:io';
import 'package:dart_application_1/dart_application_1.dart' as parking;
import 'package:dart_application_1/database_service.dart';
import 'package:dart_application_1/location_service.dart';

void main(List<String> arguments) async {
  final dbService = DatabaseService(
    host: 'localhost',
    port: 5432,
    databaseName: 'postgres',
    username: 'postgres',
    password: 'sweety', // Replace with your actual password
  );

  final locationService = LocationService(dbService);

  print('Fetching locations...');
  final locations = await dbService.getLocations();

  // Add some sample locations if the database is empty or for testing purposes
  if (locations.isEmpty) {
    await dbService.addLocation(Location(city: 'Mumbai', longitude: 72, latitude: 19));
    await dbService.addLocation(Location(city: 'Delhi', longitude: 77, latitude: 28));
    await dbService.addLocation(Location(city: 'Bangalore', longitude: 77, latitude: 12));
    // Re-fetch locations after adding new ones
    final updatedLocations = await dbService.getLocations();
    print('Updated locations found:');
    for (var location in updatedLocations) {
      print('City: ${location.city}, Longitude: ${location.longitude}, Latitude: ${location.latitude}');
    }
  } else {
    print('Existing locations:');
    for (var location in locations) {
      print('City: ${location.city}, Longitude: ${location.longitude}, Latitude: ${location.latitude}');
    }
  }

  // 1. Setup Parking Lot (Singleton)
  var parkingLot = parking.ParkingLot(); // Get the singleton instance
  parkingLot.setParkingRatePerMinute(5.0); // Set initial rate to 5.0 as requested
  var admin = parking.Admin("Super Admin");

  // 2. Add Floors
  var floor1 = parking.ParkingFloor(1);
  var floor2 = parking.ParkingFloor(2);
  admin.addFloor(parkingLot, floor1);
  admin.addFloor(parkingLot, floor2);

  // 3. Add Parking Spots to Floor 1 using the Admin's factory
  admin.addParkingSpot(floor1, parking.SpotType.fourwheeler, "F12");

  // 4. Add Parking Spots to Floor 2 using the Admin's factory
  admin.addParkingSpot(floor2, parking.SpotType.fourwheeler, "F22");
  
  // Add additional floors and spots to match the screenshot if necessary for F32, F42
  var floor3 = parking.ParkingFloor(3);
  var floor4 = parking.ParkingFloor(4);
  admin.addFloor(parkingLot, floor3);
  admin.addFloor(parkingLot, floor4);
  admin.addParkingSpot(floor3, parking.SpotType.fourwheeler, "F32");
  admin.addParkingSpot(floor4, parking.SpotType.fourwheeler, "F42");

  // 5. Add Entrance and Exit Panels
  var entrancePanel1 = parking.EntrancePanel("ENT1", parkingLot);
  var exitPanel1 = parking.ExitPanel("EXT1", parkingLot);
  admin.addEntrancePanel(parkingLot, entrancePanel1);
  admin.addExitPanel(parkingLot, exitPanel1);

  parkingLot.displayAvailableSpots(); // This will trigger the display board to show initial spots

  // --- Interactive User Interface ---
  // Removed interactive menu loop and hardcoded values for demonstration.
  // This code directly executes the 'Find Nearby Locations' logic to match the image output.

  var currentLat = 17.0;
  var currentLon = 78.0;
  var radius = 1000.0; // A large radius to capture multiple locations as in the image

  if (currentLat != null && currentLon != null && radius != null && radius > 0) {
    print("Searching for nearby locations...");
    final allLocations = await dbService.getLocations();

    Location? nearestCity;
    double minDistance = double.infinity;
    for (var loc in allLocations) {
      final distance = locationService.calculateDistance(currentLat, currentLon, loc.latitude.toDouble(), loc.longitude.toDouble());
      if (distance < minDistance) {
        minDistance = distance;
        nearestCity = loc;
      }
    }

    if (nearestCity != null) {
      print("Nearest city: ${nearestCity.city} (${currentLat}, ${currentLon}) - Distance: ${minDistance.toStringAsFixed(2)} km");
    }

    Location? exactMatch;
    try {
      exactMatch = allLocations.firstWhere((loc) => loc.latitude == currentLat && loc.longitude == currentLon);
    } catch (e) {
      // No exact match found
    }

    if (exactMatch != null) {
      print("Exact match found for the provided coordinates:${exactMatch.city}.");
    }

    final nearbyLocations = await locationService.getNearbyLocations(
        currentLat, currentLon, radius);

    if (nearbyLocations.isNotEmpty) {
      // Sort nearby locations by distance
      nearbyLocations.sort((a, b) => a.distanceKm.compareTo(b.distanceKm));

      print("Nearby locations:");
      for (var locatedDistance in nearbyLocations) {
        print("City: ${locatedDistance.location.city}, Longitude: ${locatedDistance.location.longitude}, Latitude: ${locatedDistance.location.latitude}, Distance: ${locatedDistance.distanceKm.toStringAsFixed(2)} km");
      }
    } else {
      print("No nearby locations found within ${radius}km.");
    }
  } else {
    print("Invalid input for latitude, longitude, or radius.");
  }
}