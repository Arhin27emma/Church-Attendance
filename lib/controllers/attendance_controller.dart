import '../models/attendance.dart';

class AttendanceController {
  final List<Attendance> _attendees = [];

  List<Attendance> get attendees => _attendees;

  int get totalAttendees => _attendees.length;

  Attendance registerAttendee({
    required String name,
    required String churchGroup,
    required String contactNumber,
  }) {
    final attendee = Attendance(
      name: name,
      churchGroup: churchGroup,
      contactNumber: contactNumber,
    );

    _attendees.add(attendee);

    return attendee;
  }
}