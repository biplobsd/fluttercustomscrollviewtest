import 'package:customscrollviewtest/widgets/food_list_header_widget.dart';
import 'package:customscrollviewtest/widgets/food_list_widget.dart';
import 'package:customscrollviewtest/widgets/campaign_widget.dart';
import 'package:customscrollviewtest/widgets/restaurant_info_app_bar_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: CustomScrollView(slivers: [
            RestaurantInfoAppBarWidget(),

            CampaignWidget(),

            FoodListHeaderWidget(),

            FoodListWidget(),
          ],
        ),
      ),
    );
  }
}
