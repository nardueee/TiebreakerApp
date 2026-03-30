import 'package:flutter/material.dart';
import 'processing_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tiebreaker'),
        backgroundColor: Colors.grey[500],
      ),
      backgroundColor: Colors.grey[400],
      body: Padding(
          padding: const EdgeInsets.all(50.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(labelText: 'What decision are you making'),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[500],
              foregroundColor: Colors.black,
            ),
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ProcessingScreen(decision: _controller.text)));
                }
              },
              child: const Text('Help Me Decide')
          ),
        ],
      )
    ),
    );
  }
}
