import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StudentModel serialization', () {
    test('toJson and fromJson preserve all fields', () {
      final student = StudentModel(
        docId: 'doc-123',
        id: 2230605,
        name: 'Yasin Shams',
        department: 'CSE',
        cgpa: 3.85,
      );

      final json = student.toJson();
      expect(json, {
        'id': 2230605,
        'name': 'Yasin Shams',
        'department': 'CSE',
        'cgpa': 3.85,
      });

      final restored = StudentModel.fromJson(json, docId: 'doc-123');
      expect(restored.docId, 'doc-123');
      expect(restored.id, 2230605);
      expect(restored.name, 'Yasin Shams');
      expect(restored.department, 'CSE');
      expect(restored.cgpa, 3.85);
    });

    test('fromJson handles int cgpa and string numeric inputs', () {
      final restored = StudentModel.fromJson({
        'id': '2230605',
        'name': 'Test Student',
        'department': 'EEE',
        'cgpa': 4,
      });

      expect(restored.id, 2230605);
      expect(restored.cgpa, 4.0);
    });
  });
}
