class Trip {
  String id;
  String destination;
  DateTime startDate;
  DateTime endDate;
  String notes;
  String? imagePath;

  Trip({
    required this.id,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.notes,
    this.imagePath,
  });

  // Map-ൽ നിന്ന് Trip object സൃഷ്ടിക്കുന്നതിന്
  factory Trip.fromMap(Map<dynamic, dynamic> map) {
    return Trip(
      id: map['id'],
      destination: map['destination'],
      startDate: DateTime.fromMillisecondsSinceEpoch(map['startDate']),
      endDate: DateTime.fromMillisecondsSinceEpoch(map['endDate']),
      notes: map['notes'],
      imagePath: map['imagePath'],
    );
  }

  // Trip object-നെ Map-ആക്കി മാറ്റുന്നതിന്
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'destination': destination,
      'startDate': startDate.millisecondsSinceEpoch,
      'endDate': endDate.millisecondsSinceEpoch,
      'notes': notes,
      'imagePath': imagePath,
    };
  }
}