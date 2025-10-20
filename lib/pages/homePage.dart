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
            child: SizedBox(
              // A reasonable height for two rows of square widgets + text
              height: 500, // Adjusted height, fine-tune as needed
              child: Column(
                children: [
                  // Row 1 of Square Feature Widgets
                  Expanded(
                    child: Row(
                      children: [
                        // Soil Test
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1, // Forces the widget to be square
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Soil Test Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => SoilTestPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6), // Consistent margin around each square
                                decoration: BoxDecoration(
                                  color: Colors.blueGrey[100], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.science, color: Colors.blueGrey[700], size: 40), // Darker icon for contrast
                              ),
                            ),
                          ),
                        ),
                        // Nearby Labs
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Nearby Labs Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => LabsMapPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.teal[100], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.location_on, color: Colors.teal[700], size: 40),
                              ),
                            ),
                          ),
                        ),
                        // Crop Advice
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Crop Advice Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => CropAdvicePage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.brown[100], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.agriculture, color: Colors.brown[700], size: 40),
                              ),
                            ),
                          ),
                        ),
                        // Weather Report
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Weather Report Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => WeatherPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.cloud, color: Colors.grey[700], size: 40),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Text labels for Row 1
                  // Removed explicit Padding and used SizedBox for minimal vertical space
                  // const SizedBox(height: 2), // Reduced space between widgets and text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        Expanded(child: Text("Soil Test", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                        Expanded(child: Text("Nearby Labs", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                        Expanded(child: Text("Crop Advice", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                        Expanded(child: Text("Weather", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16), // This gap is between the first set of features+text and the second set

                  // Row 2 of Square Feature Widgets
                  Expanded(
                    child: Row(
                      children: [
                        // Pest Control
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Pest Control Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => PestControlPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.grey[300], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.bug_report, color: Colors.grey[800], size: 40),
                              ),
                            ),
                          ),
                        ),
                        // Market Prices
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Market Prices Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => MarketPricesPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.lightGreen[100], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.trending_up, color: Colors.lightGreen[700], size: 40),
                              ),
                            ),
                          ),
                        ),
                        // Fertilizer Calculator
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Fertilizer Calculator Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => FertilizerCalculatorPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.blue[100], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.calculate, color: Colors.blue[700], size: 40),
                              ),
                            ),
                          ),
                        ),
                        // Expert Chat
                        Expanded(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: GestureDetector(
                              onTap: () {
                                debugPrint("Expert Chat Clicked");
                                // Navigator.push(context, MaterialPageRoute(builder: (context) => ExpertChatPage()));
                              },
                              child: Container(
                                margin: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.purple[100], // Muted color
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(Icons.chat, color: Colors.purple[700], size: 40),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Text labels for Row 2
                  // Removed explicit Padding and used SizedBox for minimal vertical space
                  const SizedBox(height: 4), // Reduced space between widgets and text
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        Expanded(child: Text("Pest Control", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                        Expanded(child: Text("Market Prices", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                        Expanded(child: Text("Fertilizer Calc", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                        Expanded(child: Text("Expert Chat", textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                      ],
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
