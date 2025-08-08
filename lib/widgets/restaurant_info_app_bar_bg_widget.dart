
import 'package:flutter/material.dart';

class RestaurantInfoAppBarBgWidget extends StatelessWidget {
  const RestaurantInfoAppBarBgWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 150),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        child: Image.network(
          'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
