
import 'package:flutter/material.dart';

class CampaignWidgetDesktop extends StatelessWidget {
  const CampaignWidgetDesktop({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 150, top: 2, bottom: 2),
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(10),
          topRight: Radius.circular(10)
        )
      ),
      child: Row(children: [
        Icon(Icons.campaign, color: Colors.white, size: 20),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            "New Menu Alert: Enjoy our fresh selection of kebabs, sides, and desserts-crafted to satisfy every craving!",
            style: TextStyle(color: Colors.white, fontSize: 10),
          ),
        ),

      ],
      ),
    );
  }
}
