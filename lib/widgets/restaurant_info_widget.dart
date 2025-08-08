
import 'package:customscrollviewtest/widgets/info_icon_button_widget.dart';
import 'package:flutter/material.dart';

class RestaurantInfoWidget extends StatelessWidget {
  const RestaurantInfoWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final collapsed = constraints.maxHeight <= 90 + 25;
        return AnimatedContainer(
          duration: Duration(milliseconds: 300),
          margin: collapsed
              ? EdgeInsets.only(left: 25, top: 5)
              : EdgeInsets.zero,
          child: Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                if (!collapsed)
                  BoxShadow(
                    color: Colors.grey.withAlpha(100),
                    spreadRadius: 3,
                    blurRadius: 7,
                  ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: FittedBox(child: const SizedBox(height: 8)),
                ),
                Row(children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.orange),
                    ),
                    child: CircleAvatar(
                      radius: 20,
                      backgroundImage: NetworkImage(
                        'https://stackfood-web.6amtech.com/assets/img/logo.png',
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hungry Puppets",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Dhaka, Bangladesh",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.favorite,
                        size: 14,
                        color: Colors.orange.withAlpha(100),
                      ),
                      SizedBox(height: 5),
                      Icon(Icons.share, size: 14, color: Colors.orange),
                    ],
                  ),
                ],
                ),
                Flexible(
                  child: FittedBox(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InfoIconButtonWidget(
                            icon: Icons.watch_later_outlined,
                            label: "30-40-min",
                          ),
                          const SizedBox(width: 20),
                          InfoIconButtonWidget(
                            icon: Icons.location_on_outlined,
                            label: "Location",
                          ),
                          const SizedBox(width: 20),
                          InfoIconButtonWidget(
                            icon: Icons.star_border_outlined,
                            label: "3 + Ratting",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
