import 'package:flutter/material.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 10.0, top: 5, right: 10),
      decoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: () {},
        child: Icon(Icons.chevron_left, color: Colors.white, size: 30),
      ),
    );
  }
}
