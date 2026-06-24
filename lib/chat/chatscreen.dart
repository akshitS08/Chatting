import 'package:flutter/material.dart';
import '../services/socket_service.dart';
import '../widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  final SocketService socketService;
  final String username;

  const ChatScreen({
    super.key,
    required this.socketService,
    required this.username,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController messageController = TextEditingController();
  List<Map<String, dynamic>> messages = [];

  @override
  void initState() {
    super.initState();
    setupListeners();
  }

  void setupListeners() {
    widget.socketService.onUserJoined = (name) {
      setState(() => messages.add({"text": "$name joined the chat", "system": true}));
    };

    widget.socketService.onUserLeft = (name) {
      setState(() => messages.add({"text": "$name left the chat", "system": true}));
    };

    widget.socketService.onMessageReceived = (name, message) {
      setState(() {
        messages.add({"text": "$name: $message", "me": false});
      });
    };
  }

  void sendMessage() {
    final msg = messageController.text.trim();
    if (msg.isEmpty) return;

    widget.socketService.send(msg);

    setState(() {
      messages.add({"text": "Me: $msg", "me": true});
    });

    messageController.clear();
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
        child: Column(
          children: [
            SizedBox(height: 40),

            Padding(
              padding: EdgeInsets.all(16),
              child: Image.asset(
                "assets/images/chat.png",
                height: 100,
                width: 100,
              ),
            ),

            Expanded(
              child: Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  decoration: BoxDecoration(
                    border: Border.all(width: 1.5, color: Colors.black),
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: ListView.builder(
                    padding: EdgeInsets.all(20),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];

                      if (msg["system"] == true) {
                        return Center(
                          child: Text(
                            msg["text"],
                            style: TextStyle(color: Colors.black),
                          ),
                        );
                      }

                      return Align(
                        alignment: msg["me"] == true
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: ChatBubble(text: msg["text"]),
                      );
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Type your message...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: sendMessage,
                    child: Text("Send"),
                  )
                ],
              ),
            ),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
