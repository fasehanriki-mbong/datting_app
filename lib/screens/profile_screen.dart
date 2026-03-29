import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Profile"),
        backgroundColor: Colors.pink,
      ),

      body: Column(
        children: [

          const SizedBox(height: 30),

          const CircleAvatar(
            radius: 60,
            backgroundImage: NetworkImage(
                "https://picsum.photos/200"
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Riki, 23",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Love travelling and coffee ☕",
            style: TextStyle(fontSize: 16),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
            ),
            onPressed: () {},

            child: const Text("Edit Profile"),
          )

        ],
      ),
    );
  }
}