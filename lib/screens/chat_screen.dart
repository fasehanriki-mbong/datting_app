import 'package:flutter/material.dart';
import 'chat_detail_screen.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  final List chats = const [

    {
      "name": "Anna",
      "message": "Hi there 👋",
      "image": "https://picsum.photos/200?1"
    },

    {
      "name": "Sofia",
      "message": "How are you?",
      "image": "https://picsum.photos/200?2"
    },

    {
      "name": "Luna",
      "message": "Nice to meet you",
      "image": "https://picsum.photos/200?3"
    },

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats"),
        backgroundColor: Colors.pink,
      ),

      body: ListView.builder(

        itemCount: chats.length,

        itemBuilder: (context, index) {

          var chat = chats[index];

          return ListTile(

            leading: CircleAvatar(
              backgroundImage: NetworkImage(chat["image"]),
            ),

            title: Text(chat["name"]),
            subtitle: Text(chat["message"]),

            onTap: () {

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatDetailScreen(
                    name: chat["name"],
                    image: chat["image"],
                  ),
                ),
              );

            },
          );
        },
      ),
    );
  }
}