import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:aut_cse464_class_project/provider/student_management_provider.dart';
import 'package:aut_cse464_class_project/widgets/student_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  late StudentManagementProvider studentManagementProvider;

  @override
  void initState() {
    studentManagementProvider =
        Provider.of<StudentManagementProvider>(context, listen: false);
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      studentManagementProvider.fetchStudents();
    });
  }

  void addStudentInTheListAtTheTop() {
    final st = StudentModel(
      id: 1000000,
      name: "TEST USER",
      department: "CSE",
      cgpa: 0.00,
    );
    studentManagementProvider.addStudent(student: st);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        title: const Text("Student List"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addStudentInTheListAtTheTop,
        backgroundColor: Colors.pink,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: Consumer<StudentManagementProvider>(
        builder: (context, studentManagementProvider, _) {
          if (studentManagementProvider.isLoading &&
              studentManagementProvider.studentList.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: studentManagementProvider.studentList.length,
            itemBuilder: (context, index) {
              return StudentCard(
                student: studentManagementProvider.studentList[index],
              );
            },
          );
        },
      ),
    );
  }
}
