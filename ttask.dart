import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EventsPage(),
    );
  }
}

class EventCard extends StatelessWidget {
  const EventCard({
    required this.title,
    required this.date,
    required this.location,
    super.key,
  });

  final String title;
  final String date;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.event),
        title: Text(title),
        subtitle: Text('$date • $location'),
      ),
    );
  }
}

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Події')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: const [
          EventCard(
            title: 'Flutter Meetup Uzhhorod',
            date: '2 листопада 2026',
            location: 'Онлайн',
          ),
          EventCard(
            title: 'Хакатон',
            date: '20 жовтня 2026',
            location: 'УЖУ',
          ),
          EventCard(
            title: 'Воркшоп: Архітектура Dart',
            date: '6 грудня 2026',
            location: 'Онлайн',
          ),
        ],
      ),
    );
  }
}