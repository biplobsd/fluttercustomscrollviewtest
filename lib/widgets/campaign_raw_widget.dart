
import 'package:flutter/material.dart';

class CampaignRawWidget extends StatelessWidget {
  const CampaignRawWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(children: [
        Icon(Icons.campaign, color: Colors.white),
        SizedBox(width: 10),

        Expanded(
          child: Text(
            "New Menu Alert: Enjoy our fresh selection of kebabs, sides, and desserts-crafted to satisfy every craving!",
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),

      ],
      ),
    );
  }
}
