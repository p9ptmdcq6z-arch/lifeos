import 'dart:async';
import 'package:flutter/material.dart';

class AiChatBubble extends StatefulWidget {
  final String message;
  final bool isUser;
  final bool typing;

  const AiChatBubble({
    super.key,
    required this.message,
    required this.isUser,
    this.typing = false,
  });

  @override
  State<AiChatBubble> createState() => _AiChatBubbleState();
}

class _AiChatBubbleState extends State<AiChatBubble> {
  String _displayedText = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    if (!widget.isUser && widget.typing) {
      _startTyping();
    } else {
      _displayedText = widget.message;
    }
  }

  void _startTyping() {
    int index = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 18), (timer) {
      if (index >= widget.message.length) {
        timer.cancel();
        return;
      }
      setState(() {
        _displayedText += widget.message[index];
        index++;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isUser = widget.isUser;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 340),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isUser
                ? const Color(0xFF3A7AFE)
                : Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            _displayedText,
            style: const TextStyle(
              color: Colors.white,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}
