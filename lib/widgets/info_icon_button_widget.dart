
import 'package:flutter/material.dart';

class InfoIconButtonWidget extends StatelessWidget {
  final IconData icon;
  final String label;

  const InfoIconButtonWidget({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 16, color: Colors.orange),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 10)),
      ],
    );
  }
}
