import 'package:flutter/material.dart';
import 'package:purity/core/utilities/app_colors.dart';

class PulsingArrowWidget extends StatefulWidget {
  const PulsingArrowWidget({Key? key}) : super(key: key);

  @override
  State<PulsingArrowWidget> createState() => _PulsingArrowWidgetState();
}

class _PulsingArrowWidgetState extends State<PulsingArrowWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    // Moves up and down slightly (vertical axis)
    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, 0.2), // Adjust 0.2 for distance
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _offsetAnimation,
      child: Container(
        width: 30,
        height: 30,
        decoration: const BoxDecoration(
          color: AppColors.primaryColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(0, 2),
            )
          ],
        ),
        child: const Icon(
          Icons.arrow_upward,
          color: Colors.white,
          size: 20,
        ),
      ),
    );
  }
}
