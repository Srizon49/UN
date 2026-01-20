import 'package:flutter/material.dart';

class AdminScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Panel")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          adminTile(Icons.people, "Manage Students"),
          adminTile(Icons.security, "Access Control"),
          adminTile(Icons.analytics, "Reports"),
          adminTile(Icons.logout, "Logout", context),
        ],
      ),
    );
  }

  Widget adminTile(IconData icon, String title, [BuildContext? ctx]) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.deepPurple),
        title: Text(title),
        onTap: title == "Logout" && ctx != null
            ? () => Navigator.pop(ctx)
            : null,
      ),
    );
  }
}
