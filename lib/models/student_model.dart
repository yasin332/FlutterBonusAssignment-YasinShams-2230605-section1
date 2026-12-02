import 'package:cloud_firestore/cloud_firestore.dart';

class StudentModel {
  final String? docId;
  final int id;
  final String name;
  final String department;
  final double cgpa;

  StudentModel({
    this.docId,
    required this.id,
    required this.name,
    required this.department,
    required this.cgpa,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json, {String? docId}) {
    final rawId = json['id'];
    final rawCgpa = json['cgpa'];

    return StudentModel(
      docId: docId,
      id: rawId is num ? rawId.toInt() : int.tryParse('$rawId') ?? 0,
      name: (json['name'] ?? '').toString(),
      department: (json['department'] ?? '').toString(),
      cgpa: rawCgpa is num ? rawCgpa.toDouble() : double.tryParse('$rawCgpa') ?? 0.0,
    );
  }

  factory StudentModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    return StudentModel.fromJson(doc.data() ?? {}, docId: doc.id);
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'department': department,
      'cgpa': cgpa,
    };
  }

  Map<String, dynamic> toMap() => toJson();

  StudentModel copyWith({
    String? docId,
    int? id,
    String? name,
    String? department,
    double? cgpa,
  }) {
    return StudentModel(
      docId: docId ?? this.docId,
      id: id ?? this.id,
      name: name ?? this.name,
      department: department ?? this.department,
      cgpa: cgpa ?? this.cgpa,
    );
  }

  @override
  String toString() {
    return "ID: $id , name: $name, department: $department , CGPA: $cgpa ";
  }
}
