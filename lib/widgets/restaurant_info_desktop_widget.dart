import 'package:customscrollviewtest/widgets/campaign_widget_desktop.dart';
import 'package:customscrollviewtest/widgets/info_icon_button_widget.dart';
import 'package:flutter/material.dart';

class RestaurantInfoDesktopWidget extends StatelessWidget {
  const RestaurantInfoDesktopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only( left:10, right: 10, bottom: 10, top: 40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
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
              Flexible(child: CampaignWidgetDesktop()),
              Container(
                padding: EdgeInsets.only(left: 150, right: 10),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Column(
                            children: [
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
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
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 40,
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
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.only(left: 10, bottom: 10, top: 15),
                          decoration: BoxDecoration(
                            color: Colors.orange.withAlpha(50),
                            borderRadius: BorderRadius.circular(10),
                          ),
                         child: Center(
                           child: Text('Discound/Offers'),
                         ),

                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          left: 30,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.orange, width: 0.5),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(50),
                  spreadRadius: 5,
                  blurRadius: 5,
                ),
              ],
            ),
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.only(top: 20),
            child: CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/images/logo.png',
              ),
            ),
          ),
        ),
      ],
    );
  }
}
