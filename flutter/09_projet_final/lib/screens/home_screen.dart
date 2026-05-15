import 'package:flutter/material.dart';
import '../models/appointment.dart';
import '../widgets/appointment_tile.dart';
import 'add_appointment_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Simple in-memory list of appointments
  final List<Appointment> _appointments = [
    Appointment(
      title: 'Consultation médicale',
      date: DateTime.now(),
      description: 'Consultation avec le Dr. Martin',
    ),
    Appointment(
      title: 'Réunion d\'équipe',
      date: DateTime.now(),
      description: 'Réunion mensuelle de l\'équipe',
    ),
    Appointment(
      title: 'Réunion d\'équipe',
      date: DateTime.now(),
      description: 'Réunion mensuelle de l\'équipe',
    ),
    Appointment(
      title: 'Réunion d\'équipe',
      date: DateTime.now(),
      description: 'Réunion mensuelle de l\'équipe',
    ),
    Appointment(
      title: 'Réunion d\'équipe',
      date: DateTime.now(),
      description: 'Réunion mensuelle de l\'équipe',
    ),
    Appointment(
      title: 'Réunion d\'équipe',
      date: DateTime.now(),
      description: 'Réunion mensuelle de l\'équipe',
    ),
  ];

  void _addAppointment(Appointment appointment) {
    setState(() {
      _appointments.add(appointment);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion de Rendez‑vous'),
      ),
      body: _appointments.isEmpty
          ? const Center(child: Text('Aucun rendez‑vous.'))
          : ListView.builder(
              itemCount: _appointments.length,
              itemBuilder: (context, index) {
                final appointment = _appointments[index];
                return AppointmentTile(appointment: appointment);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newAppointment = await Navigator.push<Appointment>(
            context,
            MaterialPageRoute(
              builder: (_) => const AddAppointmentScreen(),
            ),
          );
          if (newAppointment != null) {
            _addAppointment(newAppointment);
          }
        },
        child: const Icon(Icons.add),
        tooltip: 'Ajouter un rendez‑vous',
      ),
    );
  }
}
