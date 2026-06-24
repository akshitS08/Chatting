import 'package:flutter/material.dart';
import '../services/socket_service.dart';
import 'chatscreen.dart';

class JoinScreen extends StatefulWidget {
  const JoinScreen({super.key});

  @override
  State<JoinScreen> createState() => _JoinScreenState();
}

class _JoinScreenState extends State<JoinScreen> {
  final TextEditingController nameController = TextEditingController();
  final socketService = SocketService();

  @override
  void initState() {
    super.initState();
    socketService.connect();
  }

  void joinChat() {
    final name = nameController.text.trim();
    if (name.isEmpty) return;

    socketService.joinChat(name);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(
          socketService: socketService,
          username: name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE3CCFF), Color(0xFFB388FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Enter your name",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,     // WHITE text
                  ),
                ),

                const SizedBox(height: 20),

                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,    // White input box
                    hintText: "Your name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: 120,
                  child: ElevatedButton(
                    onPressed: joinChat,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Join"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
