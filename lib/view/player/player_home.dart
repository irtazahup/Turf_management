import 'package:flutter/material.dart';

class PlayerHome extends StatefulWidget {
  const PlayerHome({Key? key}) : super(key: key);

  @override
  State<PlayerHome> createState() => _PlayerHomeState();
}

class _PlayerHomeState extends State<PlayerHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Player Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to Player Home'),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () {}, child: const Text('Start Game')),
          ],
        ),
      ),
    );
  }
}
