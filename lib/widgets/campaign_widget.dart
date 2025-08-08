import 'package:customscrollviewtest/widgets/campaign_raw_widget.dart';
import 'package:flutter/material.dart';

class CampaignWidget extends StatelessWidget {
  const CampaignWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      backgroundColor: Colors.green,
      toolbarHeight: 55,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: CampaignRawWidget(),
        ),
      ),
    );
  }
}
