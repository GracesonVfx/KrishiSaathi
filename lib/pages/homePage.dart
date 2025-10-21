import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:krishisaathi/chat_page.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart'; // Import for location

class Homepage extends StatefulWidget { // Changed to StatefulWidget
  Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> { // State class for Homepage
  final user = FirebaseAuth.instance.currentUser!;
  final TextEditingController _homepageMessageController = TextEditingController();

  // Weather data variables
  String _weatherDescription = "Loading...";
  String _temperature = "--°C";
  String _locationName = "Fetching location...";
  IconData _weatherIcon = Icons.cloud_off;
  bool _isWeatherLoading = false;
  String? _weatherErrorMessage; // To display if weather fetching fails

  @override
  void initState() {
    super.initState();
    _fetchWeatherData(); // Fetch weather data when the page initializes
  }

  Future<void> _handleRefresh() async {
    debugPrint("Refreshing data...");
    await _fetchWeatherData(); // Refresh weather data on pull-to-refresh
    return await Future.delayed(const Duration(seconds: 1));
  }

  // Helper to determine weather icon based on description
  IconData _getWeatherIcon(String description) {
    if (description.toLowerCase().contains('clear')) {
      return Icons.wb_sunny_rounded;
    } else if (description.toLowerCase().contains('cloud')) {
      return Icons.cloud;
    } else if (description.toLowerCase().contains('rain')) {
      return Icons.umbrella;
    } else if (description.toLowerCase().contains('snow')) {
      return Icons.ac_unit;
    } else if (description.toLowerCase().contains('storm') || description.toLowerCase().contains('thunder')) {
      return Icons.flash_on;
    } else if (description.toLowerCase().contains('drizzle')) {
      return Icons.cloudy_snowing; // Drizzle icon
    } else if (description.toLowerCase().contains('fog') || description.toLowerCase().contains('mist') || description.toLowerCase().contains('haze')) {
      return Icons.foggy; // Fog/mist icon
    }
    return Icons.cloud_queue; // Default icon
  }


  Future<void> _fetchWeatherData() async {
    setState(() {
      _isWeatherLoading = true;
      _weatherErrorMessage = null; // Clear previous errors
    });

    try {
      // 1. Request Location Permissions and get position
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showErrorDialog('Location Permission Denied', 'Please grant location access to get local weather data.');
          setState(() {
            _weatherErrorMessage = 'Location access denied.';
            _isWeatherLoading = false;
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showErrorDialog('Location Permission Denied Permanently', 'Location access is permanently denied. Please enable it from app settings.');
        setState(() {
          _weatherErrorMessage = 'Location access permanently denied.';
          _isWeatherLoading = false;
        });
        return;
      }

      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      final lat = position.latitude;
      final lon = position.longitude;

      // 2. Fetch Weather Data from OpenWeatherMap
      final String? apiKey = dotenv.env['OPENWEATHER_API_KEY'];
      if (apiKey == null) {
        _showErrorDialog('API Key Not Found', 'Please set OPENWEATHER_API_KEY in your .env file.');
        setState(() {
          _weatherErrorMessage = 'Weather API Key missing.';
          _isWeatherLoading = false;
        });
        return;
      }

      final String apiUrl =
          'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric';

      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _temperature = '${data['main']['temp'].round()}°C';
          _weatherDescription = data['weather'][0]['description'];
          _locationName = data['name'];
          _weatherIcon = _getWeatherIcon(_weatherDescription);
        });
      } else {
        debugPrint("Failed to load weather: ${response.statusCode} - ${response.body}");
        _showErrorDialog('Weather Error', 'Failed to fetch weather data. Status: ${response.statusCode}');
        setState(() {
          _weatherErrorMessage = 'Failed to fetch weather data.';
        });
      }
    } catch (e) {
      debugPrint("Error fetching weather: $e");
      _showErrorDialog('Error', 'An unexpected error occurred while fetching weather: $e');
      setState(() {
        _weatherErrorMessage = 'Could not fetch weather data. Check internet/permissions.';
      });
    } finally {
      setState(() {
        _isWeatherLoading = false;
      });
    }
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: <Widget>[
          TextButton(
            child: const Text('Okay'),
            onPressed: () {
              Navigator.of(ctx).pop();
            },
          ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final Color primaryGreen = const Color(0xFF4CAF50);
    final Color accentBlue = const Color(0xFF2196F3);
    final Color darkGrey = const Color(0xFF373F51);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: primaryGreen,
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.eco_outlined, color: Colors.white, size: 28),
            const SizedBox(width: 8),
            Text(
              "Krishi",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ],
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(
                user.displayName ?? 'Farmer User',
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              accountEmail: Text(
                user.email ?? 'no_email@example.com',
                style: GoogleFonts.poppins(
                  color: Colors.white.withAlpha((255 * 0.7).round()),
                ),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  user.email != null ? user.email![0].toUpperCase() : 'U',
                  style: GoogleFonts.poppins(
                    fontSize: 40.0,
                    color: primaryGreen,
                  ),
                ),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryGreen, primaryGreen.withAlpha((255 * 0.8).round())],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            _buildDrawerItem(context, Icons.home, "Home", () {
              debugPrint("Home clicked");
              Navigator.pop(context);
            }),
            _buildDrawerItem(context, Icons.contacts, "Contacts", () {
              debugPrint("Contacts clicked");
              Navigator.pop(context);
            }),
            _buildDrawerItem(context, Icons.apps, "Modules", () {
              debugPrint("Modules clicked");
              Navigator.pop(context);
            }),
            _buildDrawerItem(context, Icons.feedback, "Feedback/Report", () {
              debugPrint("Feedback clicked");
              Navigator.pop(context);
            }),
            const Divider(),
            _buildDrawerItem(context, Icons.logout, "Sign Out", () {
              FirebaseAuth.instance.signOut();
            }, isSignOut: true),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: LiquidPullToRefresh(
              color: primaryGreen,
              onRefresh: _handleRefresh,
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  // --- Weather Card ---
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [accentBlue.withAlpha((255 * 0.8).round()), accentBlue.withAlpha((255 * 0.6).round())],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: accentBlue.withAlpha((255 * 0.2).round()),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: _isWeatherLoading
                        ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                        : _weatherErrorMessage != null
                        ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline, color: Colors.red[200], size: 40),
                          const SizedBox(height: 10),
                          Text(
                            _weatherErrorMessage!,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.red[100],
                            ),
                          ),
                          TextButton(
                            onPressed: _fetchWeatherData,
                            child: Text(
                              'Retry',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                        : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Weather Today",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withAlpha((255 * 0.7).round()),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(_weatherIcon, color: Colors.amberAccent, size: 48),
                            const SizedBox(width: 15),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _temperature,
                                  style: GoogleFonts.poppins(
                                    fontSize: 48,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  "${_weatherDescription[0].toUpperCase()}${_weatherDescription.substring(1)}, $_locationName", // Capitalize description
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    color: Colors.white.withAlpha((255 * 0.7).round()),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // --- Feature Grid ---
                  Text(
                    "Smart Farming Tools",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 15),
                  GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      childAspectRatio: 0.85,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemCount: _featureItems.length,
                    itemBuilder: (context, index) {
                      final item = _featureItems[index];
                      return _buildFeatureCard(
                        context,
                        icon: item['icon'] as IconData,
                        label: item['label'] as String,
                        color: item['color'] as Color,
                        onTap: () {
                          debugPrint("${item['label']} Clicked");
                          // Add navigation logic here
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 30),

                  // --- News & Updates Section ---
                  Text(
                    "News & Updates",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildNewsCard(
                          context,
                          'assets/images/farming_techniques.png',
                          'New farming techniques for better yield',
                          onTap: () => debugPrint("News 1 tapped"),
                        ),
                        _buildNewsCard(
                          context,
                          'assets/images/tomatoes.png',
                          'Govt. launches new farmer subsidy program',
                          onTap: () => debugPrint("News 2 tapped"),
                        ),
                        _buildNewsCard(
                          context,
                          'assets/images/market_trends.png',
                          'Rising demand for organic produce',
                          onTap: () => debugPrint("News 3 tapped"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),

          // --- Bottom Chat/Search Bar ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: darkGrey,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha((255 * 0.2).round()),
                  spreadRadius: 2,
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
                    child: Text(
                      "Hello ${user.email!.split('@')[0]}! How can I assist you today?",
                      style: GoogleFonts.poppins(
                        color: Colors.white.withAlpha((255 * 0.7).round()),
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: Colors.white70, size: 28),
                      onPressed: () {
                        debugPrint("Add button tapped");
                      },
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: Colors.white.withAlpha((255 * 0.15).round()),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField(
                          controller: _homepageMessageController, // Assign the controller
                          style: GoogleFonts.poppins(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Ask anything...",
                            hintStyle: GoogleFonts.poppins(color: Colors.white.withAlpha((255 * 0.54).round())),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.mic_none, color: Colors.white70, size: 28),
                      onPressed: () {
                        debugPrint("Mic button tapped");
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.send, color: Colors.white, size: 28),
                      onPressed: () {
                        final String message = _homepageMessageController.text.trim();
                        Navigator.of(context).push(
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) => ChatPage(initialMessage: message), // Pass the message
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              const begin = Offset(0.0, 1.0);
                              const end = Offset(0.0, 0.0);
                              const curve = Curves.easeOutCubic;

                              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

                              return SlideTransition(
                                position: animation.drive(tween),
                                child: child,
                              );
                            },
                          ),
                        );
                        _homepageMessageController.clear(); // Clear text after initiating chat
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper Widgets ---

  // Drawer Item Widget
  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, VoidCallback onTap, {bool isSignOut = false}) {
    return ListTile(
      leading: Icon(
        icon,
        color: isSignOut ? Colors.redAccent : const Color(0xFF4CAF50), // Red for sign out, green otherwise
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          color: isSignOut ? Colors.redAccent : Colors.grey[800],
        ),
      ),
      onTap: onTap,
    );
  }

  // Feature Card Widget
  Widget _buildFeatureCard(
      BuildContext context, {
        required IconData icon,
        required String label,
        required Color color,
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: Colors.white, // White card background
        elevation: 3, // Subtle shadow
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withAlpha((255 * 0.2).round()), // Light background for icon
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 30), // Themed icon color
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // News Card Widget
  Widget _buildNewsCard(BuildContext context, String imageUrl, String title, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180, // Fixed width for horizontal scrolling
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha((255 * 0.15).round()), // Using withAlpha
              spreadRadius: 1,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.asset( // Use Image.asset for local images
                imageUrl,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 100,
                  color: Colors.grey[200],
                  child: const Center(child: Icon(Icons.broken_image, color: Colors.grey)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.grey[800],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Define your feature items with consistent styling
  static final List<Map<String, dynamic>> _featureItems = [
    {'icon': Icons.science, 'label': 'Soil Test', 'color': Colors.orange[700]},
    {'icon': Icons.agriculture, 'label': 'Crop Advice', 'color': Colors.green[700]},
    {'icon': Icons.location_on, 'label': 'Nearby Labs', 'color': Colors.blue[700]},
    {'icon': Icons.cloud, 'label': 'Weather', 'color': Colors.teal[700]},
    {'icon': Icons.bug_report, 'label': 'Pest Control', 'color': Colors.red[700]},
    {'icon': Icons.trending_up, 'label': 'Market Prices', 'color': Colors.purple[700]},
    {'icon': Icons.calculate, 'label': 'Fertilizer Calc', 'color': Colors.brown[700]},
    {'icon': Icons.chat, 'label': 'Expert Chat', 'color': Colors.indigo[700]},
  ];
}