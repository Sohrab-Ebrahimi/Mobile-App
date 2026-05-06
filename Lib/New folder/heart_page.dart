import 'package:flutter/material.dart';

class HeartPage extends StatelessWidget {
  final int heartRate = 78;

  String getStatus() {
    if (heartRate < 60) return "Low";
    if (heartRate <= 100) return "Normal";
    return "High";
  }

  Color getColor() {
    if (heartRate < 60) return Colors.blue;
    if (heartRate <= 100) return Colors.green;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade100,

      appBar: AppBar(title: Text("Heart Rate"), centerTitle: true),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Heart Icon
                  Icon(Icons.favorite, size: 60, color: Colors.red),

                  SizedBox(height: 15),

                  Text("Your Heart Rate", style: TextStyle(fontSize: 22)),

                  SizedBox(height: 10),

                  Text(
                    "$heartRate BPM",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: getColor(),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Status: ${getStatus()}",
                    style: TextStyle(fontSize: 16, color: getColor()),
                  ),

                  SizedBox(height: 20),

                  // Progress Indicator (simple visual)
                  LinearProgressIndicator(
                    value: heartRate / 150,
                    backgroundColor: Colors.grey.shade300,
                    color: getColor(),
                  ),

                  SizedBox(height: 25),

                  // Button
                  ElevatedButton.icon(
                    onPressed: () async {
                      final result = await Navigator.pushNamed(
                        context,
                        '/details',
                        arguments: heartRate,
                      );

                      Navigator.pop(context, result);
                    },
                    icon: Icon(Icons.analytics),
                    label: Text("View Details"),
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
