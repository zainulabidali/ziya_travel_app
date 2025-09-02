import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:travel_app/models/trip_models.dart';
import 'package:travel_app/providers/trip_providers.dart';
import 'package:uuid/uuid.dart';

class AddTripScreen extends StatefulWidget {
  final Trip? existingTrip;

  AddTripScreen({this.existingTrip});

  @override
  _AddTripScreenState createState() => _AddTripScreenState();
}

class _AddTripScreenState extends State<AddTripScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _destinationController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  DateTime? _startDate;
  DateTime? _endDate;
  File? _image;
  final Uuid _uuid = Uuid();

  @override
  void initState() {
    super.initState();

    if (widget.existingTrip != null) {
      _destinationController.text = widget.existingTrip!.destination;
      _notesController.text = widget.existingTrip!.notes;
      _startDate = widget.existingTrip!.startDate;
      _endDate = widget.existingTrip!.endDate;
      if (widget.existingTrip!.imagePath != null) {
        _image = File(widget.existingTrip!.imagePath!);
      }
    }
  }

  Future<void> _getImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _saveTrip() {
    if (_formKey.currentState!.validate()) {
      if (_startDate == null || _endDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please select both start and end dates')),
        );
        return;
      }

      if (_startDate!.isAfter(_endDate!)) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Start date cannot be after end date')),
        );
        return;
      }

      final tripProvider = Provider.of<TripProvider>(context, listen: false);
      final tripId = widget.existingTrip?.id ?? _uuid.v4();

      final trip = Trip(
        id: tripId,
        destination: _destinationController.text,
        startDate: _startDate!,
        endDate: _endDate!,
        notes: _notesController.text,
        imagePath: _image?.path,
      );

      if (widget.existingTrip != null) {
        tripProvider.updateTrip(trip);
      } else {
        tripProvider.addTrip(trip);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingTrip != null ? 'Edit Trip' : 'Add New Trip'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _destinationController,
                decoration: InputDecoration(
                  labelText: 'Destination Name',
                  fillColor: const Color.fromARGB(33, 158, 158, 158),
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,

                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a destination name';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(33, 158, 158, 158),

                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text('Start Date'),
                  subtitle: Text(
                    _startDate == null
                        ? 'Select start date'
                        : DateFormat.yMMMd().format(_startDate!),
                  ),
                  onTap: () => _selectDate(context, true),
                  trailing: Icon(
                    Icons.calendar_today,
                    color: const Color.fromARGB(255, 14, 14, 14),
                  ),
                ),
              ),

              SizedBox(height: 16),

              Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(33, 158, 158, 158),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: ListTile(
                  title: Text('End Date'),
                  subtitle: Text(
                    _endDate == null
                        ? 'Select end date'
                        : DateFormat.yMMMd().format(_endDate!),
                  ),
                  onTap: () => _selectDate(context, false),
                  trailing: Icon(Icons.calendar_today),
                ),
              ),
              SizedBox(height: 16),

              TextFormField(
                controller: _notesController,
                decoration: InputDecoration(
                  labelText: 'Notes / Description',
                  fillColor: const Color.fromARGB(33, 158, 158, 158),
                  filled: true,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                maxLines: 3,
              ),
              SizedBox(height: 16),

              Text('Upload Photo (optional)', style: TextStyle(fontSize: 16)),
              SizedBox(height: 8),
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(33, 158, 158, 158),
                    ),
                    onPressed: () => _getImage(ImageSource.gallery),
                    child: Text(
                      'From Gallery',
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color.fromARGB(255, 7, 7, 7),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(33, 158, 158, 158),
                    ),
                    onPressed: () => _getImage(ImageSource.camera),
                    child: Text('Take Photo',style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 7, 7, 7),
                    ),),
                  ),
                ],
              ),
              SizedBox(height: 16),

              if (_image != null)
                Image.file(
                  _image!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              SizedBox(height: 32),

              ElevatedButton(
                
                onPressed: _saveTrip,
                child: Text(
                  widget.existingTrip != null ? 'Update Trip' : 'Save Trip',
                  style: TextStyle(fontSize: 18, color: const Color.fromARGB(255, 7, 7, 7)),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(195, 176, 223, 148),
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
