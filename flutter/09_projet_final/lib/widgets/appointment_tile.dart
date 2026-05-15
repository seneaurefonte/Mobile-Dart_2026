import 'package:flutter/material.dart';
import '../models/appointment.dart';
import 'package:intl/intl.dart';

class AppointmentTile extends StatelessWidget {
  final Appointment appointment;

  const AppointmentTile({Key? key, required this.appointment}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dateString = DateFormat('dd MMM yyyy – HH:mm').format(appointment.date);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: const Icon(Icons.event_note, color: Colors.indigo),
        title: Text(appointment.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(dateString),
            if (appointment.description != null && appointment.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(appointment.description!, style: const TextStyle(color: Colors.grey)),
              ),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {}, // Placeholder for future actions
      ),
    );
  }
}
