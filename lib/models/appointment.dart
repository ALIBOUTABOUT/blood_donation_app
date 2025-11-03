import 'package:flutter/material.dart';

class Appointment {
  final String location;
  final DateTime date;
  final TimeOfDay time;
  final String bloodType;

  Appointment({
    required this.location,
    required this.date,
    required this.time,
    required this.bloodType,
  });

  String get formattedDate {
    return '${date.day}/${date.month}/${date.year}';
  }

  String get formattedTime {
    return '${time.hour}:${time.minute.toString().padLeft(2, '0')}';
  }
}

class AppointmentProvider extends ChangeNotifier {
  final List<Appointment> _appointments = [];

  List<Appointment> get appointments => _appointments;

  void addAppointment(Appointment appointment) {
    _appointments.add(appointment);
    notifyListeners();
  }

  void removeAppointment(Appointment appointment) {
    _appointments.remove(appointment);
    notifyListeners();
  }
} 