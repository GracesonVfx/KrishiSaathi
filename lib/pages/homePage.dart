import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final user = FirebaseAuth.instance.currentUser!;

  Future<void> _handleRefresh() async{
    return await Future.delayed(Duration(seconds: 2));
  }

  @override
  Widget build(BuildContext context) {
    int types = 10;
    String name = "Graceson";

    return Scaffold(
      appBar: AppBar(title: Text("Krishi"), backgroundColor: Colors.deepPurple),
      body: Column(
        children: [
          //ListView Back
          Expanded(
            flex: 4,
            child: LiquidPullToRefresh(
              color: Colors.deepPurple,
              onRefresh: _handleRefresh,
              child: ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white54,
                      ),
                      height: 100,
                      alignment: Alignment(-0.8, -0.5),
                      child: Text(
                        "Weather",
                        style: TextStyle(
                          fontSize: 24.0, // Set the desired font size
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),

                  // UI Ayega
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(
                      height: 240,
                      child: Row(
                        children: [
                          // Soil Test
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Soil Test Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => SoilTestPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.redAccent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.science, color: Colors.white, size: 40),
                                    SizedBox(height: 10),
                                    Text("Soil Test",
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Nearby Labs
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Nearby Labs Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => LabsMapPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.blueAccent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.location_on, color: Colors.white, size: 40),
                                    SizedBox(height: 10),
                                    Text("Nearby Labs",
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Crop Advice
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Crop Advice Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => CropAdvicePage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.greenAccent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.agriculture, color: Colors.white, size: 40),
                                    SizedBox(height: 10),
                                    Text("Crop Advice",
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Weather Report
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Weather Report Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => WeatherPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.yellowAccent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.cloud, color: Colors.white, size: 40),
                                    SizedBox(height: 10),
                                    Text("Weather",
                                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),


                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(color: Colors.deepPurple, height: 200),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(color: Colors.deepPurple, height: 200),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Container(color: Colors.deepPurple, height: 200),
                  ),
                ],
              ),
            ),
          ),

          // Search
          Expanded(child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF373F51), // dark gray background
              borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)), // pill shape
            ),
            child: Column(
              children: [
                Expanded(child: Text("Hello "+ user.email! +" How can I assist you today", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),)),
                Expanded(
                  child: Row(
                    children: [
                      // Left + icon
                      IconButton(
                        icon: const Icon(Icons.add, color: Colors.white70),
                        onPressed: () {
                          // Action for + button
                          debugPrint("Add button tapped");
                        },
                      ),

                      // Text input
                      Expanded(
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: "Ask anything",
                            hintStyle: TextStyle(color: Colors.white54),
                            border: InputBorder.none, // removes underline
                          ),
                        ),
                      ),

                      // Mic button
                      IconButton(
                        icon: const Icon(Icons.mic_none, color: Colors.white70),
                        onPressed: () {
                          debugPrint("Mic button tapped");
                        },
                      ),

                      // Waveform button
                      IconButton(
                        icon: const Icon(Icons.graphic_eq, color: Colors.white70),
                        onPressed: () {
                          debugPrint("Waveform button tapped");
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),),)
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const SizedBox(height: 30),

            ListTile(
              title: const Text(
                "Home",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                debugPrint("Home clicked");
                Navigator.pop(context); // closes the drawer
              },
            ),

            ListTile(
              title: const Text(
                "Contacts",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                debugPrint("Contacts clicked");
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text(
                "Modules",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                debugPrint("Modules clicked");
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text(
                "Feedback/Report",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () {
                debugPrint("Feedback clicked");
                Navigator.pop(context);
              },
            ),

            ListTile(
              title: const Text(
                "Sign Out",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () => {
                FirebaseAuth.instance.signOut(),
              },
            ),
          ],
        ),
      ),
    );
  }
}
