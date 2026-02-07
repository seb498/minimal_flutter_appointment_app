import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/appointment.dart';
import '../services/appointment_service.dart';

class MyAppointmentsScreen extends StatefulWidget {
  final User currentUser;
  const MyAppointmentsScreen({super.key, required this.currentUser});

  @override
  State<MyAppointmentsScreen> createState() => _MyAppointmentsScreenState();
}

class _MyAppointmentsScreenState extends State<MyAppointmentsScreen> {
  late Future<List<Appointment>> _appointments;

  @override
  void initState() {
    super.initState();
    _loadAppointments();
  }

  void _loadAppointments() {
    _appointments = AppointmentService().getAppointmentsForPatient(
      widget.currentUser.name,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Appointments')),
      body: FutureBuilder<List<Appointment>>(
        future: _appointments,
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());

          final appointments = snapshot.data!;
          if (appointments.isEmpty)
            return const Center(child: Text("No appointments booked yet."));

          return ListView.builder(
            itemCount: appointments.length,
            itemBuilder: (context, index) {
              final a = appointments[index];
              return Card(
                child: ListTile(
                  title: Text(a.doctorName),
                  subtitle: Text("Time: ${a.timeSlot}"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
