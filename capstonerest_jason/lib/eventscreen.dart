import 'package:capstonerest_jason/appdrawer.dart';
import 'package:capstonerest_jason/listeventsscreen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';

import 'event_repository.dart';

import 'dart:io';

import 'package:image_picker/image_picker.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key, this.event});

  final Event? event;

  @override
  State<CreateEventScreen> createState() => CreateEventScreenState();
}

class CreateEventScreenState extends State<CreateEventScreen> {
  String? selectedType;
  DateTime selectedDate = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();
  double? selectedLatitude;
  double? selectedLongitude;
  String? selectedImagePath;
  bool isSaving = false;

  final ImagePicker imagePicker = ImagePicker();

  final TextEditingController titleController = TextEditingController();

  final List<String> eventTypes = [
    'Meeting',
    'Appointment',
    'Reminder',
    'Deadline',
    'Work',
    'Personal',
    'Health',
    'Learning',
    'Social',
    'Other',
  ];

  @override
  void initState() {
    super.initState();

    if (widget.event != null) {
      titleController.text = widget.event!.title;
      selectedType = widget.event!.type;
      selectedDate = widget.event!.date;
      selectedTime = widget.event!.time;
      selectedLatitude = widget.event!.latitude;
      selectedLongitude = widget.event!.longitude;
      selectedImagePath = widget.event!.imagePath;
    } else {
      Geolocator.isLocationServiceEnabled().then((isEnabled) {
        if (isEnabled) {
          Geolocator.getCurrentPosition()
              .then((position) {
                setState(() {
                  selectedLatitude = position.latitude;
                  selectedLongitude = position.longitude;
                });
              })
              .catchError((error) {
                debugPrint('Error getting current location: $error');
              });
        } else {
          debugPrint('Location services are disabled.');
        }
      });
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  Future<void> pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (picked != null) {
      setState(() => selectedTime = picked);
    }
  }

  String formatDate(DateTime date) {
    return "${date.month.toString().padLeft(2, '0')}/"
        "${date.day.toString().padLeft(2, '0')}/"
        "${date.year}";
  }

  Future<void> selectLocation(double? lat, double? lng) async {
    var url = "/map?lat=$lat&lng=$lng";
    final result = await context.push<Map<String, double>>(url);

    debugPrint('In eventscreen: Location selected: $result');

    if (!mounted || result == null) return;

    debugPrint('In eventscreen2: Location selected: $result');

    setState(() {
      selectedLatitude = result['lat'];
      selectedLongitude = result['lng'];
      debugPrint(
        'In eventscreen3: Location selected: $selectedLatitude, $selectedLongitude',
      );
    });
  }

  Future<void> selectImage() async {
    final XFile? image = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        selectedImagePath = image.path;
      });
    }
  }

  Widget displayPickedImage(XFile pickedFile) {
    if (kIsWeb) {
      // On web, pickedFile.path is a blob URL
      return Image.network(pickedFile.path);
    } else {
      // On mobile/desktop, use Image.file
      return Image.file(File(pickedFile.path));
    }
  }

  // Creates a new event, or updates the existing one, in Firebase Data Connect.
  Future<void> saveEvent() async {
    if (selectedType == null || titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter an event title and select a type.'),
        ),
      );
      return;
    }

    final isEditing = widget.event != null;

    final event = Event(
      id: widget.event?.id, // null for a new event
      title: titleController.text.trim(),
      type: selectedType!,
      date: selectedDate,
      time: selectedTime,
      latitude: selectedLatitude,
      longitude: selectedLongitude,
      imagePath: selectedImagePath,
    );

    setState(() => isSaving = true);

    try {
      if (isEditing) {
        await EventRepository.instance.updateEvent(event);
      } else {
        await EventRepository.instance.createEvent(event);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${event.title} ${isEditing ? 'updated' : 'created'} successfully!',
          ),
        ),
      );

      context.go('/list-events');
    } catch (e) {
      debugPrint('Failed to save event: $e');
      if (!mounted) return;
      setState(() => isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save the event. Try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffEAF0F3),

      appBar: AppBar(
        title: const Text('Create Event'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Navigation Drawer
      drawer: const AppDrawer(),

      // Event Creation Form
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "NEW EVENT",
              style: TextStyle(
                color: Colors.redAccent,
                letterSpacing: 2,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Create an event",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            const Text(
              "Schedule a meeting, appointment, or deadline.",
              style: TextStyle(color: Colors.black54, fontSize: 15),
            ),

            const SizedBox(height: 30),

            const Text(
              "EVENT TYPE",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: selectedType,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              hint: const Text("Select a type..."),
              items: eventTypes.map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (value) {
                setState(() => selectedType = value);
              },
            ),

            const SizedBox(height: 20),

            const Text(
              "EVENT TITLE",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black54,
                letterSpacing: 1,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: "e.g. Q3 Planning Review",
                fillColor: Colors.white,
                filled: true,
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Date and Time
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "DATE",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 8),

                      InkWell(
                        onTap: pickDate,
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                          child: Text(formatDate(selectedDate)),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "TIME",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 8),

                      InkWell(
                        onTap: pickTime,
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.access_time),
                          ),
                          child: Text(selectedTime.format(context)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "LOCATION",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () {
                          selectLocation(selectedLatitude, selectedLongitude);
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.location_on),
                          ),
                          child: Text(
                            selectedLatitude != null &&
                                    selectedLongitude != null
                                ? 'Lat: ${selectedLatitude!.toStringAsFixed(4)}, '
                                      'Lng: ${selectedLongitude!.toStringAsFixed(4)}'
                                : 'Select Location',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "PHOTO",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 8),

                      InkWell(
                        onTap: selectImage,
                        child: InputDecorator(
                          decoration: const InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.photo),
                          ),
                          child: Text(
                            selectedImagePath != null
                                ? 'Image Selected'
                                : 'Select Image',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const SizedBox(height: 15),

            // Display selected image
            if (selectedImagePath != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: kIsWeb
                      ? Image.network(
                          selectedImagePath!,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(selectedImagePath!),
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                ),
              ),

            const SizedBox(height: 30),

            // Create Event Button
            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isSaving ? null : saveEvent,
                child: isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        widget.event == null ? 'Save Event' : 'Update Event',
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
