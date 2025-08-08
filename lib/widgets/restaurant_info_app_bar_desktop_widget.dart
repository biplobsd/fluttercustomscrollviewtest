import 'package:customscrollviewtest/widgets/restaurant_info_app_bar_bg_widget.dart';
import 'package:customscrollviewtest/widgets/restaurant_info_desktop_widget.dart';
import 'package:flutter/material.dart';

class RestaurantInfoAppBarDesktopWidget extends StatelessWidget {
  const RestaurantInfoAppBarDesktopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 400,
      toolbarHeight: 150,
      pinned: true,
      backgroundColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        background: RestaurantInfoAppBarBgWidget(),
        titlePadding: EdgeInsets.symmetric(horizontal: 10),
        title: RestaurantInfoDesktopWidget(),
      ),
    );
  }
}
