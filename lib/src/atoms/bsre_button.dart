import 'package:flutter/material.dart';
import '../foundations/bsre_tokens.dart';

class BsreButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isSmall;

  const BsreButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.isSmall = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: BsreTokens.primary,
        minimumSize: Size(0, isSmall ? 32 : 40), // Standar Tinggi Anti-Gepeng
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(BsreTokens.radius),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: const TextStyle(fontFamily: BsreTokens.fontMain),
      ),
    );
  }
}
