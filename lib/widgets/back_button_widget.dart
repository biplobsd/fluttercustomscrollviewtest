import 'package:flutter/material.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(Colors.orange),
        foregroundColor: WidgetStateProperty.all(Colors.white),
      ),
      icon: Icon(Icons.chevron_left, color: Colors.white),
      onPressed: () {},
    );
  }
}
