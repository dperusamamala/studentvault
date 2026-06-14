import 'package:hive_flutter/hive_flutter.dart';
import 'package:studentvault/models/student.dart';

class StudentDatabase {
  const StudentDatabase._();

  static const String boxName = 'students';

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(StudentAdapter().typeId)) {
      Hive.registerAdapter(StudentAdapter());
    }
    await Hive.openBox<Student>(boxName);
  }

  static Box<Student> get box => Hive.box<Student>(boxName);

  static List<StudentEntry> getStudents() {
    return box.keys.map((key) {
      return StudentEntry(key: key, student: box.get(key)!);
    }).toList()
      ..sort(
        (first, second) => first.student.name.toLowerCase().compareTo(
              second.student.name.toLowerCase(),
            ),
      );
  }

  static Future<void> addStudent(Student student) {
    return box.add(student);
  }

  static Future<void> updateStudent(dynamic key, Student student) {
    return box.put(key, student);
  }

  static Future<void> deleteStudent(dynamic key) {
    return box.delete(key);
  }
}
