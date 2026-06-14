import 'package:flutter_test/flutter_test.dart';
import 'package:studentvault/models/student.dart';

void main() {
  test('student copyWith keeps existing values when not replaced', () {
    const student = Student(
      name: 'Ali Khan',
      rollNumber: '12',
      studentClass: '10-A',
      phoneNumber: '03001234567',
      email: 'ali@example.com',
      imagePath: '/tmp/ali.png',
    );

    final updated = student.copyWith(phoneNumber: '03111234567');

    expect(updated.name, 'Ali Khan');
    expect(updated.rollNumber, '12');
    expect(updated.studentClass, '10-A');
    expect(updated.phoneNumber, '03111234567');
    expect(updated.email, 'ali@example.com');
    expect(updated.imagePath, '/tmp/ali.png');
  });
}
