import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'package:travel_app/models/trip_models.dart';

class TripProvider with ChangeNotifier {
  List<Trip> _trips = [];

  List<Trip> get trips => _trips;

  // ആരംഭിക്കുമ്പോൾ ഡാറ്റ ലോഡ് ചെയ്യുന്നു
  Future<void> loadTrips() async {
    final tripsBox = Hive.box('trips');
    _trips = tripsBox.values.map((data) => Trip.fromMap(data)).toList();
    notifyListeners();
  }

  // പുതിയ ട്രിപ്പ് ചേർക്കുന്നു
  Future<void> addTrip(Trip trip) async {
    final tripsBox = Hive.box('trips');
    await tripsBox.put(trip.id, trip.toMap());
    _trips.add(trip);
    notifyListeners();
  }

  // ട്രിപ്പ് ഡിലീറ്റ് ചെയ്യുന്നു
  Future<void> deleteTrip(String id) async {
    final tripsBox = Hive.box('trips');
    await tripsBox.delete(id);
    _trips.removeWhere((trip) => trip.id == id);
    notifyListeners();
  }

  // ട്രിപ്പ് അപ്ഡേറ്റ് ചെയ്യുന്നു
  Future<void> updateTrip(Trip updatedTrip) async {
    final tripsBox = Hive.box('trips');
    await tripsBox.put(updatedTrip.id, updatedTrip.toMap());
    final index = _trips.indexWhere((trip) => trip.id == updatedTrip.id);
    if (index != -1) {
      _trips[index] = updatedTrip;
      notifyListeners();
    }
  }
}