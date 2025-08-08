import 'package:customscrollviewtest/widgets/campaign_widget.dart';
import 'package:customscrollviewtest/widgets/food_list_header_widget.dart';
import 'package:customscrollviewtest/widgets/food_list_widget.dart';
import 'package:customscrollviewtest/widgets/restaurant_info_app_bar_widget.dart';
import 'package:flutter/material.dart';

class MobileWidget extends StatelessWidget {
  const MobileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        RestaurantInfoAppBarWidget(),

        CampaignWidget(),

        FoodListHeaderWidget(),

        SliverToBoxAdapter(child: const SizedBox(height: 10)),
        FoodListWidget(),
      ],
    );
  }
}
