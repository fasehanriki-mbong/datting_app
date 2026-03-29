import 'package:flutter/material.dart';

class ChatDetailScreen extends StatefulWidget {
  final String name;
  final String image;

  const ChatDetailScreen({
    super.key,
    required this.name,
    required this.image,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {

  final TextEditingController _messageController = TextEditingController();

  List messages = [
    {"text": "Hi 👋", "isMe": false},
    {"text": "Hello!", "isMe": true},
    {"text": "How are you?", "isMe": false},
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Row(
          children: [

            CircleAvatar(
              backgroundImage: NetworkImage(widget.image),
            ),

            const SizedBox(width: 10),

            Text(widget.name)
          ],
        ),
      ),

      body: Column(
        children: [

          // CHAT MESSAGES
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: messages.length,

              itemBuilder: (context, index) {

                var message = messages[index];

                return Align(
                  alignment: message["isMe"]
                      ? Alignment.centerRight
                      : Alignment.centerLeft,

                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 5),

                    padding: const EdgeInsets.all(12),

                    decoration: BoxDecoration(
                      color: message["isMe"]
                          ? Colors.pink
                          : Colors.grey.shade300,

                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Text(
                      message["text"],
                      style: TextStyle(
                        color: message["isMe"]
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // MESSAGE INPUT
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            color: Colors.white,

            child: Row(
              children: [

                IconButton(
                  icon: const Icon(Icons.image),
                  onPressed: () {},
                ),

                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: const InputDecoration(
                      hintText: "Type a message...",
                      border: InputBorder.none,
                    ),
                  ),
                ),

                IconButton(
                  icon: const Icon(Icons.send, color: Colors.pink),
                  onPressed: () {

                    if (_messageController.text.isNotEmpty) {

                      setState(() {
                        messages.add({
                          "text": _messageController.text,
                          "isMe": true
                        });
                      });

                      _messageController.clear();
                    }

                  },
                ),

              ],
            ),
          )

        ],
      ),
    );
  }
}