import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/appointment.dart';

class AppointmentService {
  static const String _appointmentsKey = 'appointments';

  /// Save a new appointment
  Future<void> bookAppointment(Appointment appointment) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> existing = prefs.getStringList(_appointmentsKey) ?? [];
    existing.add(
      jsonEncode({
        'doctorName': appointment.doctorName,
        'patientName': appointment.patientName,
        'timeSlot': appointment.timeSlot,
      }),
    );

    await prefs.setStringList(_appointmentsKey, existing);
  }

  /// Get all appointments
  Future<List<Appointment>> getAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> existing = prefs.getStringList(_appointmentsKey) ?? [];

    return existing.map((s) {
      final Map<String, dynamic> data = jsonDecode(s);
      return Appointment(
        doctorName: data['doctorName'],
        patientName: data['patientName'],
        timeSlot: data['timeSlot'],
      );
    }).toList();
  }

  /// Get appointments for a specific patient
  Future<List<Appointment>> getAppointmentsForPatient(
    String patientName,
  ) async {
    final all = await getAppointments();
    return all.where((a) => a.patientName == patientName).toList();
  }

  /// Get appointments for a specific doctor
  Future<List<Appointment>> getAppointmentsForDoctor(String doctorName) async {
    final all = await getAppointments();
    return all.where((a) => a.doctorName == doctorName).toList();
  }
}
