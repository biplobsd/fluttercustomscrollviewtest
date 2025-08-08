import 'package:customscrollviewtest/utils/responsive_layout.dart';
import 'package:customscrollviewtest/widgets/desktop_widget.dart';
import 'package:customscrollviewtest/widgets/mobile_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: ResponsiveLayout(
          mobile: MobileWidget(),
          desktop: DesktopWidget(),
        ),
      ),
    );
  }
}
