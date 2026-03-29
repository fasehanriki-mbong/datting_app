import 'package:flutter/material.dart';
import 'package:swipe_cards/swipe_cards.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<SwipeItem> _swipeItems = [];
  late MatchEngine _matchEngine;

  final List profiles = [
    {
      "name": "Anna",
      "age": "22",
      "image": "https://picsum.photos/400/600?1"
    },
    {
      "name": "Sofia",
      "age": "24",
      "image": "https://picsum.photos/400/600?2"
    },
    {
      "name": "Luna",
      "age": "21",
      "image": "https://picsum.photos/400/600?3"
    },
  ];

  @override
  void initState() {
    super.initState();

    for (var profile in profiles) {
      _swipeItems.add(
        SwipeItem(
          content: profile,
          likeAction: () {
            print("LIKE ${profile["name"]}");
          },
          nopeAction: () {
            print("NOPE ${profile["name"]}");
          },
        ),
      );
    }

    _matchEngine = MatchEngine(swipeItems: _swipeItems);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Discover"),
        backgroundColor: Colors.pink,
      ),

      body: Center(
        child: SwipeCards(
          matchEngine: _matchEngine,
          itemBuilder: (context, index) {

            var profile = profiles[index];

            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [

                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.network(
                      profile["image"],
                      height: double.infinity,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Text(
                      "${profile["name"]}, ${profile["age"]}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          onStackFinished: () {
            print("No more profiles");
          },
        ),
      ),
    );
  }
}