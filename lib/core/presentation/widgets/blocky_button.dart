import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class BlockyButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final double height;
  final IconData? icon;

  const BlockyButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.color = AppTheme.emeraldGreen,
    this.textColor = Colors.white,
    this.height = 56,
    this.icon,
  }) : super(key: key);

  @override
  State<BlockyButton> createState() => _BlockyButtonState();
}

class _BlockyButtonState extends State<BlockyButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Container(
        height: widget.height,
        padding: EdgeInsets.only(bottom: 4, right: 4),
        child: Stack(
          children: [
            // Shadow Layer (Bottom-right offset)
            Positioned(
              top: 4,
              left: 4,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            // Main Button Layer (moves on press)
            AnimatedContainer(
              duration: const Duration(milliseconds: 50),
              margin: EdgeInsets.only(
                top: _isPressed ? 4 : 0,
                left: _isPressed ? 4 : 0,
              ),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.icon != null) ...[
                    Icon(widget.icon, color: widget.textColor, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Flexible(
                    child: Text(
                      widget.text,
                      style: AppTheme.headingStyle.copyWith(
                        fontSize: 16,
                        color: widget.textColor,
                      ),
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
