import 'package:flutter/material.dart';

class EmojiSuggestionBar extends StatelessWidget {
  final bool isVisible;
  final Function(String) onEmojiSelected;

  const EmojiSuggestionBar({
    Key? key,
    required this.isVisible,
    required this.onEmojiSelected,
  }) : super(key: key);

  List<String> _getSmartEmojis() {
    // Mock logic for smart suggestions
    return ['😊', '😂', '👍', '❤️', '🔥', '🎉', '🤔', '👀'];
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: isVisible ? 50 : 0,
      curve: Curves.easeOut,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E1E).withOpacity(0.9),
          border: const Border(
            top: BorderSide(color: Color(0xFF00E5FF), width: 0.5),
          ),
        ),
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          children: _getSmartEmojis().map((e) => _EmojiChip(
            emoji: e,
            onTap: () => onEmojiSelected(e),
          )).toList(),
        ),
      ),
    );
  }
}

class _EmojiChip extends StatelessWidget {
  final String emoji;
  final VoidCallback onTap;

  const _EmojiChip({required this.emoji, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          emoji,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
