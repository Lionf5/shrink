import 'package:flutter/material.dart';

class DraggableAvatar extends StatefulWidget {
  final String dpUrl;
  final String? hiddenMessage;

  const DraggableAvatar({
    Key? key,
    required this.dpUrl,
    this.hiddenMessage,
  }) : super(key: key);

  @override
  _DraggableAvatarState createState() => _DraggableAvatarState();
}

class _DraggableAvatarState extends State<DraggableAvatar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    // Move up by 50 pixels
    _offsetAnimation = Tween<double>(begin: 0, end: -50).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.hiddenMessage == null) {
      return CircleAvatar(
        radius: 20,
        backgroundImage: NetworkImage(widget.dpUrl),
      );
    }

    return GestureDetector(
      onLongPressStart: (_) => _controller.forward(),
      onLongPressEnd: (_) => _controller.reverse(),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Hidden Message (Behind)
          FadeTransition(
            opacity: _opacityAnimation,
            child: Container(
              transform: Matrix4.translationValues(0, 20, 0), // Slightly offset
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                widget.hiddenMessage!,
                style: const TextStyle(color: Colors.white, fontSize: 10),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          // Avatar (Foreground)
          AnimatedBuilder(
            animation: _offsetAnimation,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, _offsetAnimation.value),
                child: CircleAvatar(
                  radius: 20,
                  backgroundImage: NetworkImage(widget.dpUrl),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
