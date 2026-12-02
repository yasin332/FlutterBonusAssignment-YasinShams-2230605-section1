import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:aut_cse464_class_project/provider/student_management_provider.dart';
import 'package:aut_cse464_class_project/screens/add_students_page.dart';
import 'package:aut_cse464_class_project/widgets/student_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FirebaseStudentsPage extends StatelessWidget {
  const FirebaseStudentsPage({super.key});

  void _showEditDialog(
    BuildContext context,
    StudentManagementProvider provider,
    StudentModel student,
  ) {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(text: student.name);
    final idController = TextEditingController(text: student.id.toString());
    final departmentController =
        TextEditingController(text: student.department);
    final cgpaController = TextEditingController(text: student.cgpa.toString());

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Update Student'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Student Name'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Name is required';
                    }
                    if (value.trim().length < 5) {
                      return 'Name must be at least 5 letters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: idController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Student ID'),
                  validator: (value) {
                    if (value == null ||
                        value.trim().isEmpty ||
                        int.tryParse(value.trim()) == null) {
                      return 'Enter a valid id';
                    }
                    if (value.trim().length != 7) {
                      return 'ID must be 7 digits';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: cgpaController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Student CGPA'),
                  validator: (value) {
                    final parsed = double.tryParse(value?.trim() ?? '');
                    if (parsed == null || parsed < 0 || parsed > 4.0) {
                      return 'Enter a valid CGPA (0.0 - 4.0)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: departmentController,
                  decoration:
                      const InputDecoration(labelText: 'Department / Info'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Department is required';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              if (!formKey.currentState!.validate() || student.docId == null) {
                return;
              }
              final updated = StudentModel(
                docId: student.docId,
                id: int.parse(idController.text.trim()),
                name: nameController.text.trim(),
                department: departmentController.text.trim(),
                cgpa: double.parse(cgpaController.text.trim()),
              );

              final success = await provider.updateStudent(
                docId: student.docId!,
                student: updated,
              );

              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? 'Student updated in Firestore'
                          : 'Failed to update: ${provider.errorMessage}',
                    ),
                  ),
                );
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    StudentManagementProvider provider,
    StudentModel student,
  ) async {
    if (student.docId == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Student'),
        content: Text('Delete ${student.name} from Firestore?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final success = await provider.deleteStudent(docId: student.docId!);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? '${student.name} deleted from Firestore'
                : 'Failed to delete: ${provider.errorMessage}',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<StudentManagementProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        title: const Text('Firebase Students (Live)'),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddStudentsPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<StudentModel>>(
        stream: provider.getStudentsStream(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Error loading students from Firestore:\n${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final students = snapshot.data ?? [];

          if (students.isEmpty) {
            return const Center(
              child: Text(
                'No students found in Firestore.\nTap + to add a student.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: students.length,
            itemBuilder: (context, index) {
              final student = students[index];
              return StudentCard(
                student: student,
                onEdit: () => _showEditDialog(context, provider, student),
                onDelete: () => _confirmDelete(context, provider, student),
              );
            },
          );
        },
      ),
    );
  }
}
