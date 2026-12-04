import 'dart:collection';

import 'package:capstonerest_jason/appdrawer.dart';
import 'package:capstonerest_jason/event_repository.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:table_calendar/table_calendar.dart';

class CreateCalendarScreen extends StatefulWidget {
  const CreateCalendarScreen({super.key});

  @override
  State<CreateCalendarScreen> createState() => _CreateCalendarScreenState();
}

class _CreateCalendarScreenState extends State<CreateCalendarScreen> {
  CalendarFormat _calendarFormat = CalendarFormat.month;

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();

  // Events organized by calendar date.
  final LinkedHashMap<DateTime, List<String>> _events =
      LinkedHashMap<DateTime, List<String>>(
        equals: isSameDay,
        hashCode: (key) => key.day * 1000000 + key.month * 10000 + key.year,
      );

  List<String> _getEventsForDay(DateTime day) {
    final date = DateTime(day.year, day.month, day.day);
    return _events[date] ?? [];
  }

  @override
  void initState() {
    super.initState();

    _events[DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
        )] =
        [];

    loadCalendarEvents();
  }

  Future<void> loadCalendarEvents() async {
    final loadedEvents = await EventRepository.instance.listEvents();

    setState(() {
      _events.clear();

      for (final event in loadedEvents) {
        final eventDate = DateTime(
          event.date.year,
          event.date.month,
          event.date.day,
        );

        _events.putIfAbsent(eventDate, () => []);
        _events[eventDate]!.add(event.title);
      }
    });
  }

  List<String> getEventsForDay(DateTime day) {
    return _events[DateTime(day.year, day.month, day.day)] ?? [];
  }

  void _addEvent() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Reminder'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter reminder title',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty && _selectedDay != null) {
                final date = DateTime(
                  _selectedDay!.year,
                  _selectedDay!.month,
                  _selectedDay!.day,
                );

                setState(() {
                  _events.putIfAbsent(date, () => []);
                  _events[date]!.add(controller.text.trim());
                });

                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedEvents = _selectedDay == null
        ? <String>[]
        : _getEventsForDay(_selectedDay!);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Calendar'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            tooltip: 'Today',
            onPressed: () {
              setState(() {
                _focusedDay = DateTime.now();
                _selectedDay = DateTime.now();
              });
            },
          ),
        ],
      ),

      drawer: const AppDrawer(),

      body: Column(
        children: [
          TableCalendar<String>(
            firstDay: DateTime.utc(2020, 1, 1),
            lastDay: DateTime.utc(2035, 12, 31),
            focusedDay: _focusedDay,

            calendarFormat: _calendarFormat,

            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),

            eventLoader: _getEventsForDay,

            onDaySelected: (selectedDay, focusedDay) {
              setState(() {
                _selectedDay = selectedDay;
                _focusedDay = focusedDay;
              });
            },

            onFormatChanged: (format) {
              setState(() {
                _calendarFormat = format;
              });
            },

            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },

            calendarStyle: const CalendarStyle(
              todayDecoration: BoxDecoration(
                color: Colors.orange,
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Colors.indigo,
                shape: BoxShape.circle,
              ),
              markerDecoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              outsideDaysVisible: false,
            ),

            headerStyle: const HeaderStyle(
              formatButtonVisible: true,
              titleCentered: true,
              formatButtonShowsNext: false,
            ),
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedDay == null
                      ? 'Select a Date'
                      : 'Events for ${_selectedDay!.month}/'
                            '${_selectedDay!.day}/'
                            '${_selectedDay!.year}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: _addEvent,
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.indigo,
                    size: 30,
                  ),
                  tooltip: 'Add Reminder',
                ),
              ],
            ),
          ),

          Expanded(
            child: selectedEvents.isEmpty
                ? const Center(
                    child: Text(
                      'No reminders for this date.',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: selectedEvents.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 5,
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.notifications_active,
                            color: Colors.indigo,
                          ),
                          title: Text(selectedEvents[index]),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _addEvent,
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
