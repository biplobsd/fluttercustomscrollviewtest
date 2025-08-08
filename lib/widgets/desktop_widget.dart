import 'package:customscrollviewtest/widgets/food_list_header_widget.dart';
import 'package:customscrollviewtest/widgets/food_list_widget.dart';
import 'package:customscrollviewtest/widgets/restaurant_info_app_bar_desktop_widget.dart';
import 'package:flutter/material.dart';

class DesktopWidget extends StatelessWidget {
  const DesktopWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(slivers: [

        RestaurantInfoAppBarDesktopWidget(),

        FoodListHeaderWidget(),

        SliverToBoxAdapter(child: const SizedBox(height: 10)),
        FoodListWidget(),
      ],
    );
  }
}
