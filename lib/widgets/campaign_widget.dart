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
        ),
      ),
    );
  }
}
