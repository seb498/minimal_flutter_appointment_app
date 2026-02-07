import '../models/user.dart';
import '../models/doctor.dart';

/// Pre-seeded Users (Patients and Doctors)
final List<User> preSeededUsers = [
  // Patients
  User(
    username: 'patient1',
    password: 'patient123',
    name: 'Rahul Sharma',
    role: 'patient',
  ),
  User(
    username: 'patient2',
    password: 'patient123',
    name: 'Priya Nair',
    role: 'patient',
  ),

  // Doctors
  User(
    username: 'aisha',
    password: 'aisha123',
    name: 'Aisha Mehta',
    role: 'doctor',
  ),
  User(
    username: 'rohan',
    password: 'rohan123',
    name: 'Rohan Verma',
    role: 'doctor',
  ),
  User(
    username: 'neha',
    password: 'neha123',
    name: 'Neha Kapoor',
    role: 'doctor',
  ),
  User(
    username: 'arjun',
    password: 'arjun123',
    name: 'Arjun Iyer',
    role: 'doctor',
  ),
  User(
    username: 'kavita',
    password: 'kavita123',
    name: 'Kavita Rao',
    role: 'doctor',
  ),
];

/// Pre-seeded Doctors (profiles with specialties and availability)
final List<Doctor> preSeededDoctors = [
  Doctor(
    name: 'Dr. Aisha Mehta',
    specialty: 'Cardiologist',
    rate: 1200,
    availability: [
      'Mon 09:00',
      'Mon 10:00',
      'Tue 09:00',
      'Tue 10:00',
      'Wed 09:00',
      'Wed 10:00',
      'Thu 09:00',
      'Thu 10:00',
      'Fri 09:00',
      'Fri 10:00',
    ],
  ),
  Doctor(
    name: 'Dr. Rohan Verma',
    specialty: 'Dermatologist',
    rate: 800,
    availability: ['Mon 10:00', 'Wed 11:00', 'Fri 12:00'],
  ),
  Doctor(
    name: 'Dr. Neha Kapoor',
    specialty: 'Pediatrician',
    rate: 900,
    availability: [
      'Tue 09:30',
      'Wed 10:30',
      'Thu 11:30',
      'Fri 12:30',
      'Sat 13:30',
    ],
  ),
  Doctor(
    name: 'Dr. Arjun Iyer',
    specialty: 'Orthopedic',
    rate: 1500,
    availability: ['Mon 11:00', 'Tue 12:00', 'Wed 13:00', 'Thu 14:00'],
  ),
  Doctor(
    name: 'Dr. Kavita Rao',
    specialty: 'General Physician',
    rate: 600,
    availability: [
      'Mon 09:00',
      'Tue 10:00',
      'Wed 11:00',
      'Thu 12:00',
      'Fri 13:00',
      'Sat 09:00',
    ],
  ),
];
