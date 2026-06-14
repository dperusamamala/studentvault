import 'package:hive/hive.dart';

class Student {
  const Student({
    required this.name,
    required this.rollNumber,
    required this.studentClass,
    required this.phoneNumber,
    required this.email,
    this.imagePath,
  });

  final String name;
  final String rollNumber;
  final String studentClass;
  final String phoneNumber;
  final String email;
  final String? imagePath;

  Student copyWith({
    String? name,
    String? rollNumber,
    String? studentClass,
    String? phoneNumber,
    String? email,
    String? imagePath,
  }) {
    return Student(
      name: name ?? this.name,
      rollNumber: rollNumber ?? this.rollNumber,
      studentClass: studentClass ?? this.studentClass,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}

class StudentEntry {
  const StudentEntry({
    required this.key,
    required this.student,
  });

  final dynamic key;
  final Student student;
}

class StudentAdapter extends TypeAdapter<Student> {
  @override
  final int typeId = 1;

  @override
  Student read(BinaryReader reader) {
    final fieldCount = reader.readByte();
    final fields = <int, dynamic>{};

    for (var i = 0; i < fieldCount; i++) {
      fields[reader.readByte()] = reader.read();
    }

    return Student(
      name: fields[0] as String? ?? '',
      rollNumber: fields[1] as String? ?? '',
      studentClass: fields[2] as String? ?? '',
      phoneNumber: fields[3] as String? ?? '',
      email: fields[4] as String? ?? '',
      imagePath: fields[5] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Student obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.rollNumber)
      ..writeByte(2)
      ..write(obj.studentClass)
      ..writeByte(3)
      ..write(obj.phoneNumber)
      ..writeByte(4)
      ..write(obj.email)
      ..writeByte(5)
      ..write(obj.imagePath);
  }
}
