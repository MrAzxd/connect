import 'package:flutter/material.dart';
import 'package:freelance_connect_fyp/utils/constants/colors.dart';

class ClientInnerChatScreen extends StatefulWidget {
  final String title; // Screen title (e.g., Client Name / Chat Title)
  const ClientInnerChatScreen({super.key, required this.title});

  @override
  State<ClientInnerChatScreen> createState() => _ClientInnerChatScreenState();
}

class _ClientInnerChatScreenState extends State<ClientInnerChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.add({"user": _controller.text}); // user message
    });

    _controller.clear();

    // (Optional) Fake reply for demo
    Future.delayed(Duration(seconds: 1), () {
      setState(() {
        _messages.add({"bot": "This is a sample reply."});
      });
    });
  }

  void _deleteMessage(int index) {
    setState(() {
      _messages.removeAt(index);
    });
  }

  void _clearMessages() {
    setState(() {
      _messages.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
       
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(8),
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
                    padding: EdgeInsets.only(right: 20),
                    child: Icon(Icons.delete, color: Colors.white),
                  ),
                  child: Container(
                    alignment:
                        isUser ? Alignment.centerRight : Alignment.centerLeft,
                    margin: EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: isUser
                          ? MainAxisAlignment.end
                          : MainAxisAlignment.start,
                      children: [
                        if (!isUser)
                         const CircleAvatar(
                            // backgroundColor: Colors.deepPurple,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                       const  SizedBox(width: 5),
                        Flexible(
                          child: Container(
                            padding: const  EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isUser
                                  ? TColors.green
                                  : TColors.grey,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              _messages[index][isUser ? "user" : "bot"]!,
                              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                      const   SizedBox(width: 5),
                        if (isUser)
                        const  CircleAvatar(
                            // backgroundColor: Colors.deepPurple,
                            child: Icon(Icons.person, color: Colors.white),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const  EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            // color: Colors.grey[200],
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration:const InputDecoration(
                      hintText: "Type your message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send,),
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