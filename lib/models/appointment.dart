class Appointment {
  final String doctorName;
  final String patientName;
  final String timeSlot;

  Appointment({
    required this.doctorName,
    required this.patientName,
    required this.timeSlot,
  });

  Map<String, dynamic> toJson() => {
    'doctorName': doctorName,
    'patientName': patientName,
    'timeSlot': timeSlot,
  };

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
    doctorName: json['doctorName'],
    patientName: json['patientName'],
    timeSlot: json['timeSlot'],
  );
}
