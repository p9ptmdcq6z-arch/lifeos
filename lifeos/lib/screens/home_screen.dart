import 'package:flutter/material.dart';
import '../ai/lifeos_ai.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _messages = [];

  bool _chatOpen = false;
  bool _loading = false;

  Future<void> _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add("🧑‍💬 $text");
      _loading = true;
    });

    _controller.clear();

    try {
      final response = await LifeOSAI.ask(text);
      setState(() {
        _messages.add("🤖 $response");
      });
    } catch (e) {
      setState(() {
        _messages.add("❌ Erreur IA : $e");
      });
    }

    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                "LifeOS",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // BOUTON OUVERTURE CHAT
              if (!_chatOpen)
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _chatOpen = true;
                    });
                  },
                  child: const Text("Parler à LifeOS"),
                ),

              // ZONE CHAT
              if (_chatOpen) ...[
                Expanded(
                  child: ListView.builder(
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Text(
                          _messages[index],
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    },
                  ),
                ),

                if (_loading)
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: CircularProgressIndicator(),
                  ),

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        autofocus: true,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: "Écris à LifeOS...",
                          hintStyle: TextStyle(color: Colors.white54),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: _loading ? null : _sendMessage,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
