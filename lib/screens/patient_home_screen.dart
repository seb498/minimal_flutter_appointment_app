import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/doctor.dart';
import '../data/preseeded_data.dart';
import '../models/appointment.dart';
import '../services/appointment_service.dart';
import 'my_appointments_screen.dart';
import 'login_screen.dart'; // Needed for logout navigation

class PatientHomeScreen extends StatelessWidget {
  final User currentUser;

  const PatientHomeScreen({super.key, required this.currentUser});

  void _logout(BuildContext context) {
    // Navigate back to login screen and remove all previous routes
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome, ${currentUser.name}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            tooltip: 'My Appointments',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      MyAppointmentsScreen(currentUser: currentUser),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: preSeededDoctors.length,
        itemBuilder: (context, index) {
          Doctor doctor = preSeededDoctors[index];
          return Card(
            child: ListTile(
              title: Text(doctor.name),
              subtitle: Text('${doctor.specialty} - Rate: \$${doctor.rate}'),
              trailing: const Icon(Icons.arrow_forward),
              onTap: () {
                // Navigate to doctor detail screen
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DoctorDetailScreen(
                      currentUser: currentUser,
                      doctor: doctor,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Doctor Detail Screen for patient booking
class DoctorDetailScreen extends StatefulWidget {
  final User currentUser;
  final Doctor doctor;

  const DoctorDetailScreen({
    super.key,
    required this.currentUser,
    required this.doctor,
  });

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  late Future<List<Appointment>> _appointments;

  @override
  void initState() {
    super.initState();
    _loadAppointments();
  }

  void _loadAppointments() {
    // Remove "Dr." prefix to standardize doctorName
    final doctorName = widget.doctor.name.replaceAll('Dr. ', '');
    _appointments = AppointmentService().getAppointmentsForDoctor(doctorName);
  }

  Future<void> _bookAppointment(String slot) async {
    final appointment = Appointment(
      doctorName: widget.doctor.name.replaceAll('Dr. ', ''),
      patientName: widget.currentUser.name,
      timeSlot: slot,
    );

    await AppointmentService().bookAppointment(appointment);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Booked $slot with ${widget.doctor.name} successfully!'),
      ),
    );

    // Refresh appointments to update UI
    setState(() {
      _loadAppointments();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.doctor.name)),
      body: FutureBuilder<List<Appointment>>(
        future: _appointments,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final appointments = snapshot.data!;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: widget.doctor.availability.map((slot) {
              final isBooked = appointments.any((a) => a.timeSlot == slot);

              return Card(
                child: ListTile(
                  title: Text(slot),
                  trailing: ElevatedButton(
                    onPressed: isBooked ? null : () => _bookAppointment(slot),
                    child: Text(isBooked ? 'Booked' : 'Book'),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
