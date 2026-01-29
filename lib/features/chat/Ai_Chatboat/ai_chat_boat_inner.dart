// import 'package:ai_chat_boat/API/api_screen.dart';
import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/features/chat/Ai_Chatboat/Ai_Api.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';

class ChatBotScreen extends StatefulWidget {
  const ChatBotScreen({super.key});

  @override
  _ChatBotScreenState createState() => _ChatBotScreenState();
}

class _ChatBotScreenState extends State<ChatBotScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, String>> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadMessages();
  }

  Future<void> _saveMessages() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> jsonMessages =
        _messages.map((msg) => jsonEncode(msg)).toList();
    await prefs.setStringList("chat_messages", jsonMessages);
  }

  Future<void> _loadMessages() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? jsonMessages = prefs.getStringList("chat_messages");
    if (jsonMessages != null) {
      setState(() {
        _messages = jsonMessages
            .map((msg) => jsonDecode(msg) as Map<String, String>)
            .toList();
      });
    }
  }

  Future<void> _clearMessages() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("chat_messages");
    setState(() {
      _messages.clear();
    });
  }

  Future<void> _deleteMessage(int index) async {
    setState(() {
      _messages.removeAt(index);
    });
    await _saveMessages();
  }

  void _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.add({"user": _controller.text});
      _isLoading = true;
    });
    await _saveMessages();

    String userText = _controller.text;
    _controller.clear();

    String botResponse = await sendToApi(userText);

    setState(() {
      _messages.add({"bot": botResponse});
      _isLoading = false;
    });
    await _saveMessages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ChatBot"),
       
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                bool isUser = _messages[index].containsKey("user");
                return Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) => _deleteMessage(index),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: Container(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: isUser
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        if (!isUser)
                          const CircleAvatar(
                            child: Icon(Icons.smart_toy, color: Colors.white),
                          ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color:
                                  isUser ? TColors.green : TColors.grey,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _messages[index][isUser ? "user" : "bot"]!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        if (isUser)
                          const CircleAvatar(
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Bot is typing... 🤖",
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Type your message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

