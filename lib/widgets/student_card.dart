import 'package:aut_cse464_class_project/models/student_model.dart';
import 'package:flutter/material.dart';

class StudentCard extends StatelessWidget {
  final StudentModel student;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const StudentCard({
    super.key,
    required this.student,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final initial = student.name.trim().isNotEmpty
        ? student.name.trim()[0].toUpperCase()
        : '?';

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(
          student.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          "${student.department} • ID: ${student.id} • CGPA: ${student.cgpa.toStringAsFixed(2)}",
        ),
        leading: CircleAvatar(
          backgroundColor: Colors.pink,
          child: Text(
            initial,
            style: const TextStyle(fontSize: 20, color: Colors.white),
          ),
        ),
        trailing: (onEdit != null || onDelete != null)
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onEdit != null)
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      tooltip: 'Edit Student',
                      onPressed: onEdit,
                    ),
                  if (onDelete != null)
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      tooltip: 'Delete Student',
                      onPressed: onDelete,
                    ),
                ],
              )
            : null,
      ),
    );
  }
}
