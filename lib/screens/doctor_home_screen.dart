import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/appointment.dart';
import '../data/preseeded_data.dart';
import '../services/appointment_service.dart';
import 'login_screen.dart'; // For logout

class DoctorHomeScreen extends StatefulWidget {
  final User currentUser;
  const DoctorHomeScreen({super.key, required this.currentUser});

  @override
  State<DoctorHomeScreen> createState() => _DoctorHomeScreenState();
}

class _DoctorHomeScreenState extends State<DoctorHomeScreen> {
  late Future<List<Appointment>> _appointments;

  @override
  void initState() {
    super.initState();
    _loadAppointments();
  }

  void _loadAppointments() {
    // Use doctor name without "Dr." prefix for consistency
    final doctorName = widget.currentUser.name.replaceAll('Dr. ', '');
    _appointments = AppointmentService().getAppointmentsForDoctor(doctorName);
  }

  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  Future<void> _refreshAppointments() async {
    setState(() {
      _loadAppointments();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Find the doctor profile in preSeededDoctors
    final doctorProfile = preSeededDoctors.firstWhere(
      (d) =>
          d.name.replaceAll('Dr. ', '').toLowerCase() ==
          widget.currentUser.name.replaceAll('Dr. ', '').toLowerCase(),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text('Dr. ${widget.currentUser.name}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: _refreshAppointments,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: FutureBuilder<List<Appointment>>(
        future: _appointments,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final appointments = snapshot.data!;

          // Build list of all slots for this doctor
          return ListView(
            children: doctorProfile.availability.map((slot) {
              // Use try-catch to handle firstWhere null case
              Appointment? booked;
              try {
                booked = appointments.firstWhere((a) => a.timeSlot == slot);
              } catch (e) {
                booked = null;
              }

              return Card(
                child: ListTile(
                  title: Text(slot),
                  subtitle: Text(
                    booked != null
                        ? 'Booked by ${booked.patientName}'
                        : 'Available',
                    style: TextStyle(
                      color: booked != null ? Colors.red : Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: booked == null
                      ? const Icon(
                          Icons.check_circle_outline,
                          color: Colors.green,
                        )
                      : const Icon(Icons.cancel, color: Colors.red),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
