import 'package:aut_cse464_class_project/screens/add_students_page.dart';
import 'package:aut_cse464_class_project/screens/counter_page.dart';
import 'package:aut_cse464_class_project/screens/firebase_students_page.dart';
import 'package:aut_cse464_class_project/screens/student_list_page.dart';
import 'package:aut_cse464_class_project/utils/constant.dart';
import 'package:aut_cse464_class_project/widgets/custom_drawer.dart';
import 'package:aut_cse464_class_project/widgets/info_widget.dart';
import 'package:flutter/material.dart';

class MainAppHome extends StatefulWidget {
  const MainAppHome({super.key});

  @override
  State<MainAppHome> createState() => _MainAppHomeState();
}

class _MainAppHomeState extends State<MainAppHome> {
  void goToCounterPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const CounterPage()),
    );
  }

  void goToStudentListPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const StudentListPage()),
    );
  }

  void goToStudentAddPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const AddStudentsPage()),
    );
  }

  void goToFirebaseStudentsPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const FirebaseStudentsPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hi Everyone!"),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: goToCounterPage,
        backgroundColor: Colors.pink,
        child: const Icon(Icons.arrow_circle_right_outlined, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 170,
              width: double.infinity,
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "IUB CSE464 Class",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "This is a simple record keeping app of all the students in this course",
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
                  ),
                  const Spacer(),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InfoWidget(icon: Icons.people, title: "30 Students"),
                      InfoWidget(icon: Icons.present_to_all, title: "8 Present"),
                    ],
                  ),
                ],
              ),
            ),

            // NET IMAGE----------------
            Row(
              children: [
                Container(
                  height: 200,
                  width: 160,
                  color: Colors.amber,
                  child: Image.network(
                    AppConstant.natureImage,
                    errorBuilder: (context, error, stackTrace) =>
                        const Center(child: Icon(Icons.broken_image)),
                  ),
                ),
                const Spacer(),
                Container(
                  height: 200,
                  width: 170,
                  color: Colors.pink,
                  child: Image.asset(
                    AppConstant.appNatureImage,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),

            // ---------------------- Action Buttons
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Wrap(
                spacing: 12,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: goToStudentListPage,
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.pink,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text("Go TO STUDENT LIST"),
                  ),
                  ElevatedButton(
                    onPressed: goToStudentAddPage,
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text("Add Student"),
                  ),
                  ElevatedButton.icon(
                    onPressed: goToFirebaseStudentsPage,
                    icon: const Icon(Icons.cloud_done),
                    label: const Text("Firebase Students (Live)"),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.deepPurple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
