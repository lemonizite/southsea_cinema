import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';

class GeneralButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const GeneralButton(
      {super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: generalButtonStyle,
      onPressed: onPressed,
      child: Text(label),
    );
  }
}
