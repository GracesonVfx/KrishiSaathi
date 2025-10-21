// lib/chat_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:speech_to_text/speech_to_text.dart'; // Import for speech-to-text
import 'package:permission_handler/permission_handler.dart'; // Import for permission handler

// Define a ChatMessage class to hold message data
class ChatMessage {
  final String text;
  final bool isUserMessage; // true if from user, false if from AI

  ChatMessage({required this.text, required this.isUserMessage});
}

class ChatPage extends StatefulWidget {
  final String? initialMessage; // New parameter

  const ChatPage({super.key, this.initialMessage}); // Update constructor

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = []; // List to store chat messages
  bool _isLoading = false; // To show loading indicator for AI response

  // Speech-to-text variables
  final SpeechToText _speechToText = SpeechToText();
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _initSpeechToText(); // Initialize speech-to-text
    if (widget.initialMessage != null && widget.initialMessage!.isNotEmpty) {
      _messageController.text = widget.initialMessage!; // Set text if provided
      // If you want to automatically send the initial message uncomment the line below
      // WidgetsBinding.instance.addPostFrameCallback((_) => _sendMessage());
    }
  }

  // Initialize SpeechToText and check permissions
  void _initSpeechToText() async {
    // Request microphone permission on init
    var status = await Permission.microphone.status;
    if (status.isDenied) {
      await Permission.microphone.request();
    }
  }

  // Function to send message to OpenRouter API
  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: text, isUserMessage: true));
      _messageController.clear();
      _isLoading = true; // Start loading
    });

    // Replace with your OpenRouter API endpoint and model
    const String apiUrl = 'https://openrouter.ai/api/v1/chat/completions';
    const String model = 'nousresearch/deephermes-3-llama-3-8b-preview:free'; // The specified model

    // Get API key from environment variables
    final String? apiKey = dotenv.env['OPENROUTER_API_KEY'];

    if (apiKey == null) {
      _showErrorDialog('API Key not found', 'Please ensure OPENROUTER_API_KEY is set in your .env file.');
      setState(() { _isLoading = false; });
      return;
    }

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
          // Optional: You can add an X-Title header if you want to identify your app
          // 'X-Title': 'Krishi AI Chat'
        },
        body: jsonEncode({
          'model': model,
          'messages': [
            // You can add a system message here for context
            // {'role': 'system', 'content': 'You are a helpful AI assistant for farmers.'},
            ..._messages.map((msg) => {
              'role': msg.isUserMessage ? 'user' : 'assistant',
              'content': msg.text,
            }).toList(),
            {'role': 'user', 'content': text}, // Send the latest user message
          ],
          // You can add other parameters like temperature, max_tokens etc.
          // 'temperature': 0.7,
          // 'max_tokens': 150,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String aiResponse = data['choices'][0]['message']['content'];
        setState(() {
          _messages.add(ChatMessage(text: aiResponse, isUserMessage: false));
        });
      } else {
        debugPrint('OpenRouter API Error: ${response.statusCode} - ${response.body}');
        _showErrorDialog('API Error', 'Failed to get response from AI. Status: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error sending message: $e');
      _showErrorDialog('Network Error', 'Could not connect to the AI service. Check your internet connection.');
    } finally {
      setState(() {
        _isLoading = false; // Stop loading
      });
    }
  }

  // Voice-to-text logic
  void _listen() async {
    if (!_isListening) {
      bool available = await _speechToText.initialize(
        onStatus: (status) => debugPrint('STT Status: $status'),
        onError: (error) => debugPrint('STT Error: $error'),
      );
      if (available) {
        setState(() => _isListening = true);
        _speechToText.listen(
          onResult: (result) {
            setState(() {
              _messageController.text = result.recognizedWords;
            });
          },
          listenFor: const Duration(seconds: 30), // Listen for up to 30 seconds
          pauseFor: const Duration(seconds: 5), // Pause listening after 5 seconds of silence
          localeId: "en_US", // Specify locale if needed
        );
      } else {
        debugPrint("The user has denied the use of speech recognition.");
        _showErrorDialog('Microphone Access Denied', 'Please grant microphone permission in app settings to use voice input.');
      }
    } else {
      setState(() => _isListening = false);
      _speechToText.stop();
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

  // UI for a single chat bubble
  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.isUserMessage ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 10.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: message.isUserMessage ? Colors.green[100] : Colors.grey[200],
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(15),
            topRight: const Radius.circular(15),
            bottomLeft: message.isUserMessage ? const Radius.circular(15) : const Radius.circular(0),
            bottomRight: message.isUserMessage ? const Radius.circular(0) : const Radius.circular(15),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withAlpha((255 * 0.1).round()),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75), // Max width for bubbles
        child: Text(
          message.text,
          style: GoogleFonts.poppins(
            fontSize: 15,
            color: Colors.grey[800],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "AI Assistant",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF4CAF50), // Consistent app bar color
        foregroundColor: Colors.white, // Text and icon color
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return _buildMessageBubble(_messages[index]);
              },
            ),
          ),
          if (_isLoading)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                      bottomLeft: Radius.circular(0),
                      bottomRight: Radius.circular(15),
                    ),
                  ),
                  child: const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            ),
          // No Divider here, as the new input style has its own background
          Container(
            color: const Color(0xFF4CAF50), // Background color for the input row
            child: _buildTextComposer(),
          ),
        ],
      ),
    );
  }

  // Input field and send button (Refactored)
  Widget _buildTextComposer() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.white70, size: 28),
            onPressed: () {
              debugPrint("Add button tapped in ChatPage");
              // Implement file/photo attachment functionality here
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
                controller: _messageController,
                onSubmitted: (text) => _isLoading ? null : _sendMessage(),
                style: GoogleFonts.poppins(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Send a message...",
                  hintStyle: GoogleFonts.poppins(color: Colors.white.withAlpha((255 * 0.54).round())),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.mic_none,
              color: _isListening ? Colors.red : Colors.white70, // Red when listening
              size: 28,
            ),
            onPressed: _isLoading ? null : _listen, // Disable mic button when loading
          ),
          IconButton(
            icon: const Icon(Icons.send, color: Colors.white, size: 28),
            onPressed: _isLoading ? null : () => _sendMessage(), // Disable send button when loading
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _speechToText.stop(); // Stop listening if still active
    super.dispose();
  }
}