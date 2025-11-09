// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

class ProfileButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String textButton;
  const ProfileButton({super.key, required this.onPressed, required this.textButton});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(Colors.teal),
        padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 13)),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
      ),
      child: Text(
        textButton,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}