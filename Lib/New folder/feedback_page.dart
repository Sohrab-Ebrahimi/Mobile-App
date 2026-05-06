import 'package:flutter/material.dart';

class FeedbackPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 163, 206, 153),

      appBar: AppBar(title: Text("Feedback"), centerTitle: true),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.health_and_safety, size: 50, color: Colors.green),

                  SizedBox(height: 15),

                  Text(
                    "How is your condition?",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Please select your current health status",
                    style: TextStyle(color: Colors.black54),
                  ),

                  SizedBox(height: 25),

                  // GOOD BUTTON
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context, "Good");
                    },
                    icon: Icon(Icons.thumb_up),
                    label: Text("Good"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      minimumSize: Size(double.infinity, 50),
                    ),
                  ),

                  SizedBox(height: 10),

                  // BAD BUTTON
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context, "Bad");
                    },
                    icon: Icon(Icons.thumb_down),
                    label: Text("Bad"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      minimumSize: Size(double.infinity, 50),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
