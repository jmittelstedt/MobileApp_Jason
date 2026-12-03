import 'package:capstonerest_jason/appdrawer.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'event_repository.dart';

// Event Model
class Event {
  // null until the event has been saved (Data Connect generates the UUID)
  final String? id;
  final String title;
  final String type;
  final DateTime date;
  final TimeOfDay time;
  final double? latitude;
  final double? longitude;
  final String? imagePath;
  Event({
    this.id,
    required this.title,
    required this.type,
    required this.date,
    required this.time,
    this.latitude,
    this.longitude,
    this.imagePath,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    final date = DateTime.parse(json['date'].toString());
    final timeParts = json['time'].toString().split(':');

    return Event(
      id: json['id']?.toString(),
      title: json['title'],
      type: json['type'],
      date: date,
      time: TimeOfDay(
        hour: int.parse(timeParts[0]),
        minute: int.parse(timeParts[1]),
      ),
    );
  }

  String get day => date.day.toString();

  String get month {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return months[date.month - 1];
  }
}

// List Events Screen
class CreateListEventScreen extends StatefulWidget {
  const CreateListEventScreen({super.key});

  @override
  State<CreateListEventScreen> createState() => _CreateListEventScreenState();
}

class _CreateListEventScreenState extends State<CreateListEventScreen> {
  // Events collection (loaded from Firebase Data Connect)
  List<Event> events = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final loaded = await EventRepository.instance.listEvents();
      if (!mounted) return;
      setState(() {
        events = loaded;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Failed to load events: $e');
      if (!mounted) return;
      setState(() {
        errorMessage = 'Could not load events.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Navigation Drawer
      drawer: const AppDrawer(),

      // Events List
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? _buildErrorState()
          : events.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return EventCard(
                  event: event,
                  onTap: () => _showEventDetails(
                    context,
                    event,
                    onEdit: () => editEvent(context, event),
                    onDelete: () => deleteEvent(context, event),
                  ),
                );
              },
            ),

      // Create Event Button
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/events'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }

  // Error State
  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(errorMessage!, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _loadEvents,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  // Empty Events State
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.event_note_outlined,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),

          const Text(
            'No Events Yet',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            'Tap "New Event" to create your first event',
            style: TextStyle(color: Colors.grey.shade600),
          ),

          const SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: () => context.go('/events'),
            icon: const Icon(Icons.add),
            label: const Text('New Event'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Display Event Details
  void _showEventDetails(
    BuildContext context,
    Event event, {
    required VoidCallback onEdit,
    required VoidCallback onDelete,
  }) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(event.title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Type: ${event.type}'),
                const SizedBox(height: 8),
                Text(
                  'Date: ${event.date.month}/${event.date.day}/${event.date.year}',
                ),
                const SizedBox(height: 8),
                Text('Time: ${event.time.format(dialogContext)}'),
              ],
            ),
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              onPressed: () {
                Navigator.pop(dialogContext);
                onDelete();
              },
              child: const Text('Delete'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                // Opens the Create Event screen in edit mode.
                onEdit();
              },
              child: const Text('Edit'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void editEvent(BuildContext context, Event event) {
    context.go('/events', extra: event);
  }

  Future<void> deleteEvent(BuildContext context, Event event) async {
    try {
      await EventRepository.instance.deleteEvent(event.id!);
      if (!mounted) return;
      setState(() {
        events.removeWhere((item) => item.id == event.id);
      });
      ScaffoldMessenger.of(this.context)
          .showSnackBar(SnackBar(content: Text('"${event.title}" deleted')));
    } catch (e) {
      debugPrint('Failed to delete event: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(this.context).showSnackBar(
        const SnackBar(content: Text('Could not delete the event.')),
      );
    }
  }
}

// Event Card
class EventCard extends StatelessWidget {
  final Event event;
  final VoidCallback onTap;

  const EventCard({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,

        leading: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              event.day,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            Text(event.month.toUpperCase()),
          ],
        ),

        title: Text(
          event.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text('${event.type} • ${event.time.format(context)}'),

        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
