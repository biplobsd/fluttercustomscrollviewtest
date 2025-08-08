
import 'package:customscrollviewtest/widgets/custom_tune_icon_button_widget.dart';
import 'package:flutter/material.dart';

class QuickActionsAppBarWidget extends StatelessWidget {
  const QuickActionsAppBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      toolbarHeight: 140,
      expandedHeight: 140,
      backgroundColor: Colors.white,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Quick Actions",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomTuneIconButtonWidget(
                  icon: Icons.send,
                  label: 'Send',
                ),
                CustomTuneIconButtonWidget(
                  icon: Icons.receipt,
                  label: 'Request',
                ),
                CustomTuneIconButtonWidget(
                  icon: Icons.add,
                  label: 'Top Up',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
