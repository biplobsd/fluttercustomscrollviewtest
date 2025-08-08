import 'package:customscrollviewtest/widgets/back_button_widget.dart';
import 'package:customscrollviewtest/widgets/restaurant_info_app_bar_bg_widget.dart';
import 'package:customscrollviewtest/widgets/restaurant_info_widget.dart';
import 'package:flutter/material.dart';

class RestaurantInfoAppBarWidget extends StatelessWidget {
  const RestaurantInfoAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 250,
      toolbarHeight: 72,
      actionsPadding: EdgeInsets.all(10),
      excludeHeaderSemantics: true,
      surfaceTintColor: Colors.white,
      centerTitle: true,
      pinned: true,
      backgroundColor: Colors.white,
      forceElevated: true,
      leading: BackButtonWidget(),
      flexibleSpace: FlexibleSpaceBar(
        background: RestaurantInfoAppBarBgWidget(),
        titlePadding: EdgeInsets.symmetric(horizontal: 10),
        title: RestaurantInfoWidget(),
      ),
    );
  }
}
