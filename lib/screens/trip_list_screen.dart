import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:travel_app/models/trip_models.dart';
import 'package:travel_app/providers/trip_providers.dart';
import 'package:travel_app/screens/add_trip_screen.dart';
import 'package:travel_app/screens/trip_detials_screen.dart';

class TripListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tripProvider = Provider.of<TripProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('My Trips', style: TextStyle(fontWeight: FontWeight.bold)),
      actions: [
  Padding(
    padding: const EdgeInsets.only(right: 12),
    child: CircleAvatar(
      backgroundColor: Colors.black87,
      child: IconButton(
        icon: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTripScreen()),
          );
        },
      ),
    ),
  ),
],

      ),
      body: tripProvider.trips.isEmpty
          ? Center(child: Image.asset("assets/png.png"))
          : ListView.builder(
              itemCount: tripProvider.trips.length,
              itemBuilder: (context, index) {
                final trip = tripProvider.trips[index];
                return TripCard(trip: trip);
              },
            ),
    );
  }
}

class TripCard extends StatelessWidget {
  final Trip trip;

  TripCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    final tripProvider = Provider.of<TripProvider>(context, listen: false);
    final dateRange =
        '${DateFormat.yMMMd().format(trip.startDate)} - ${DateFormat.yMMMd().format(trip.endDate)}';

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: trip.imagePath != null
            ? Image.file(
                File(trip.imagePath!),
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              )
            : Icon(Icons.photo, size: 50),
        title: Text(trip.destination),
        subtitle: Text(dateRange),
        trailing: IconButton(
          icon: Icon(Icons.clear, color: Colors.red),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text('Delete Trip'),
                content: Text('Are you sure you want to delete this trip?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      tripProvider.deleteTrip(trip.id);
                      Navigator.pop(context);
                    },
                    child: Text('Delete'),
                  ),
                ],
              ),
            );
          },
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TripDetailScreen(trip: trip),
            ),
          );
        },
      ),
    );
  }
}
