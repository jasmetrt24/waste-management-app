import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _controller = TextEditingController();

  // Send message to Firestore
  void sendMessage() async {
    String userMessage = _controller.text.trim();

    if (userMessage.isEmpty) return;

    // Save chat message
    await FirebaseFirestore.instance.collection("chat").add(
        {"sender": "user", "message": userMessage, "time": Timestamp.now()});

    // Detect complaint keywords
    if (userMessage.toLowerCase().contains("complaint") ||
        userMessage.toLowerCase().contains("garbage") ||
        userMessage.toLowerCase().contains("issue")) {
      await FirebaseFirestore.instance.collection("complaints").add({
        "name": "User",
        "issue": userMessage,
        "status": "Pending",
        "time": Timestamp.now()
      });
    }

    _controller.clear();
  }

  // Simple bot reply logic
  String getBotReply(String message) {
    message = message.toLowerCase();

    if (message.contains("schedule")) {
      return "Garbage collection schedule is decided by the authority. Please check the Schedule section.";
    } else if (message.contains("vehicle")) {
      return "You can track the garbage vehicle from the Tracking section.";
    } else if (message.contains("complaint")) {
      return "Your complaint has been recorded. Our team will review it.";
    } else if (message.contains("hello") ||
        message.contains("hi") ||
        message.contains("hey")) {
      return "Hello! 👋 How can I help you today?";
    } else {
      return "Thank you for your message. Our support team will respond soon.";
    }
  }

  // Save bot reply to Firestore
  void sendBotReply(String userMessage) async {
    String reply = getBotReply(userMessage);

    await FirebaseFirestore.instance
        .collection("chat")
        .add({"sender": "bot", "message": reply, "time": Timestamp.now()});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Support Chat"),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          // Chat Messages
          Expanded(
            child: StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection("chat")
                  .orderBy("time")
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                var messages = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    var msg = messages[index];
                    bool isUser = msg["sender"] == "user";

                    return Container(
                      alignment:
                          isUser ? Alignment.centerRight : Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isUser ? Colors.green : Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          msg["message"],
                          style: TextStyle(
                            color: isUser ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Message Input
          Container(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type your message...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: () {
                    String msg = _controller.text.trim();
                    sendMessage();
                    sendBotReply(msg);
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
