import 'package:flutter/material.dart';

class StudentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Dashboard")),
      body: GridView.count(
        padding: EdgeInsets.all(16),
        crossAxisCount: 2,
        children: [
          dashboardItem(Icons.person, "Profile"),
          dashboardItem(Icons.book, "Courses"),
          dashboardItem(Icons.assignment, "Assignments"),
          dashboardItem(Icons.logout, "Logout", context),
        ],
      ),
    );
  }

  Widget dashboardItem(IconData icon, String title, [BuildContext? ctx]) {
    return Card(
      elevation: 5,
      child: InkWell(
        onTap: title == "Logout" && ctx != null
            ? () => Navigator.pop(ctx)
            : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.deepPurple),
            SizedBox(height: 10),
            Text(title),
          ],
        ),
      ),
    );
  }
}
