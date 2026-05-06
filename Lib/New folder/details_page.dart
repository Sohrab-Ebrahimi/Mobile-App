import 'package:flutter/material.dart';
import 'feedback_page.dart';

class DetailsPage extends StatelessWidget {
  final int heartRate;

  DetailsPage({required this.heartRate});

  String getStatus() {
    if (heartRate < 60) return "Low";
    if (heartRate <= 100) return "Normal";
    return "High";
  }

  String getAdvice() {
    if (heartRate < 60) {
      return "Your heart rate is lower than normal. Consider light activity.";
    } else if (heartRate <= 100) {
      return "Your heart rate is normal. Keep maintaining a healthy lifestyle.";
    } else {
      return "Your heart rate is high. Please take rest and stay calm.";
    }
  }

  Color getColor() {
    if (heartRate < 60) return Colors.blue;
    if (heartRate <= 100) return Colors.green;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 247, 206, 220),

      appBar: AppBar(title: Text("Details"), centerTitle: true),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.monitor_heart, size: 50, color: getColor()),

                  SizedBox(height: 15),

                  Text(
                    "Detailed Heart Info",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Heart Rate: $heartRate BPM",
                    style: TextStyle(fontSize: 18),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Status: ${getStatus()}",
                    style: TextStyle(fontSize: 16, color: getColor()),
                  ),

                  SizedBox(height: 15),

                  Text(
                    getAdvice(),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black54),
                  ),

                  SizedBox(height: 25),

                  ElevatedButton.icon(
                    onPressed: () async {
                      final feedback = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FeedbackPage()),
                      );

                      Navigator.pop(context, feedback);
                    },
                    icon: Icon(Icons.feedback),
                    label: Text("Give Feedback"),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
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
