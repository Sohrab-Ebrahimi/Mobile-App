import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String result = "No Feedback Yet";

  String getStatus() {
    if (result == "Good") return "Your condition looks healthy 💚";
    if (result == "Bad") return "Please take care and rest ❤️";
    return "No data available";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade100,

      appBar: AppBar(title: Text("Dashboard"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title
            Text(
              "Smart Health Monitoring",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            // Subtitle
            Text(
              "Track your heart health easily",
              style: TextStyle(color: Colors.black54),
            ),

            SizedBox(height: 30),

            // Card (Info Box)
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(Icons.favorite, color: Colors.red, size: 40),
                    SizedBox(height: 10),

                    Text("Latest Feedback", style: TextStyle(fontSize: 18)),

                    SizedBox(height: 10),

                    Text(
                      result,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(getStatus()),
                  ],
                ),
              ),
            ),

            SizedBox(height: 30),

            // Health Tip
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.info, color: Colors.blue),
                SizedBox(width: 5),
                Text("Tip: Normal heart rate is 60 - 100 BPM"),
              ],
            ),

            SizedBox(height: 30),

            // Button
            ElevatedButton.icon(
              onPressed: () async {
                final feedback = await Navigator.pushNamed(context, '/heart');

                if (feedback != null) {
                  setState(() {
                    result = feedback.toString();
                  });
                }
              },
              icon: Icon(Icons.monitor_heart),
              label: Text("Check Heart Rate"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
