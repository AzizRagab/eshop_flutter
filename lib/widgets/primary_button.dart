import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final bool outlined;
  const PrimaryButton({super.key, required this.label, this.outlined = false});

  @override
  Widget build(BuildContext context) {
    final color = const Color(0xFF00F5D4);
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        foregroundColor: outlined ? color : Colors.black,
        backgroundColor: outlined ? Colors.transparent : color,
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      onPressed: () {},
      child: Text(label),
    );
  }
}
