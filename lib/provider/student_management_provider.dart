import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class StudentManagementProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _studentsRef =>
      _firestore.collection('students');

  List<StudentModel> studentList = [];
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Sends a new student document to Cloud Firestore and updates local state.
  Future<bool> addStudent({required StudentModel student}) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final docRef = await _studentsRef.add(student.toJson());
      studentList.add(student.copyWith(docId: docRef.id));
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error adding student to Firestore: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Real-time stream of Firestore snapshots mapped to StudentModel items.
  Stream<List<StudentModel>> getStudentsStream() {
    return _studentsRef.snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => StudentModel.fromFirestore(doc))
              .toList(),
        );
  }

  /// Raw Firestore QuerySnapshot stream for direct snapshot usage.
  Stream<QuerySnapshot<Map<String, dynamic>>> get studentsSnapshotStream =>
      _studentsRef.snapshots();

  /// One-time fetch of all students from Cloud Firestore.
  Future<void> fetchStudents() async {
    _setLoading(true);
    _errorMessage = null;
    try {
      final snapshot = await _studentsRef.get();
      studentList =
          snapshot.docs.map((doc) => StudentModel.fromFirestore(doc)).toList();
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error fetching students from Firestore: $e');
    } finally {
      _setLoading(false);
    }
  }

  /// Updates an existing student document in Cloud Firestore.
  Future<bool> updateStudent({
    required String docId,
    required StudentModel student,
  }) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      await _studentsRef.doc(docId).update(student.toJson());
      final index = studentList.indexWhere((s) => s.docId == docId);
      if (index != -1) {
        studentList[index] = student.copyWith(docId: docId);
      }
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error updating student in Firestore: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Deletes a student document from Cloud Firestore.
  Future<bool> deleteStudent({required String docId}) async {
    _setLoading(true);
    _errorMessage = null;
    try {
      await _studentsRef.doc(docId).delete();
      studentList.removeWhere((s) => s.docId == docId);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint('Error deleting student from Firestore: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  void printStudentList() {
    debugPrint(studentList.toString());
  }
}
