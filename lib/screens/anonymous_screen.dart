import 'package:flutter/material.dart';

class AnonymousScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Guest Dashboard")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          children: [
            buildCard(Icons.info, "About App"),
            buildCard(Icons.visibility, "View Notices"),
            buildCard(Icons.contact_page, "Contact Admin"),
            buildCard(Icons.lock, "Login Required"),
          ],
        ),
      ),
    );
  }

  Widget buildCard(IconData icon, String title) {
    return Card(
      elevation: 4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.deepPurple),
          SizedBox(height: 10),
          Text(title),
        ],
      ),
    );
  }
}
