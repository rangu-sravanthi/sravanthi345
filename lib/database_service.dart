
import 'package:postgres/postgres.dart';

class Location {
  final String city;
  final int longitude;
  final int latitude;

  Location({required this.city, required this.longitude, required this.latitude});

  factory Location.fromMap(Map<String, dynamic> map) {
    return Location(
      city: map['city'],
      longitude: map['longitude'],
      latitude: map['latitude'],
    );
  }
}

class DatabaseService {
  final String _host;
  final int _port;
  final String _databaseName;
  final String _username;
  final String _password;

  DatabaseService({
    required String host,
    required int port,
    required String databaseName,
    required String username,
    required String password,
  })
      : _host = host,
        _port = port,
        _databaseName = databaseName,
        _username = username,
        _password = password;

  Future<List<Location>> getLocations() async {
    late final PostgreSQLConnection connection;
    try {
      connection = PostgreSQLConnection(
        _host,
        _port,
        _databaseName,
        username: _username,
        password: _password,
      );
      await connection.open();

      final results = await connection.query('SELECT city, longitude, latitude FROM Location;');

      return results.map((row) => Location.fromMap({
        'city': row[0] as String,
        'longitude': row[1] as int,
        'latitude': row[2] as int,
      })).toList();
    } catch (e) {
      print('Error fetching locations: $e');
      return [];
    } finally {
      await connection.close();
    }
  }

  Future<void> addLocation(Location location) async {
    late final PostgreSQLConnection connection;
    try {
      connection = PostgreSQLConnection(
        _host,
        _port,
        _databaseName,
        username: _username,
        password: _password,
      );
      await connection.open();

      await connection.query(
          'INSERT INTO Location (city, longitude, latitude) VALUES (@city, @longitude, @latitude);',
          substitutionValues: {
            'city': location.city,
            'longitude': location.longitude,
            'latitude': location.latitude,
          });
      print('Location ${location.city} added successfully.');
    } catch (e) {
      print('Error adding location: $e');
    } finally {
      await connection.close();
    }
  }
}
