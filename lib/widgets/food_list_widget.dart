import 'package:customscrollviewtest/models/food_item.dart';
import 'package:customscrollviewtest/widgets/custom_food_list_card_widget.dart';
import 'package:flutter/material.dart';

class FoodListWidget extends StatelessWidget {
  const FoodListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<FoodItem> foodItems = [
      FoodItem(
        name: 'Burger Deluxe',
        shortDescription:
            'Juicy grilled beef patty with fresh veggies and cheese.',
        amount: 5.99,
        imageUrl:
            'https://stackfood-admin.6amtech.com/image-proxy?url=https://stackfood-admin.6amtech.com/storage/app/public/product/2021-08-21-6120e4dcd5194.png',
      ),
      FoodItem(
        name: 'Cheese Pizza',
        shortDescription:
            'Crispy crust topped with mozzarella cheese and tomato sauce.',
        amount: 7.49,
        imageUrl:
            'https://stackfood-admin.6amtech.com/image-proxy?url=https://stackfood-admin.6amtech.com/storage/app/public/product/2021-08-21-6120e61452e2b.png',
      ),
      FoodItem(
        name: 'Chicken Wrap',
        shortDescription:
            'Grilled chicken with lettuce and mayo wrapped in soft bread.',
        amount: 4.50,
        imageUrl:
            'https://stackfood-admin.6amtech.com/image-proxy?url=https://stackfood-admin.6amtech.com/storage/app/public/product/2021-08-21-6120e5955e1d1.png',
      ),
      FoodItem(
        name: 'Veggie Salad',
        shortDescription:
            'Fresh garden vegetables served with a light dressing.',
        amount: 3.99,
        imageUrl:
            'https://stackfood-admin.6amtech.com/image-proxy?url=https://stackfood-admin.6amtech.com/storage/app/public/product/2021-08-21-6120e7a4b7b2a.png',
      ),
      FoodItem(
        name: 'Pasta Alfredo',
        shortDescription: 'Creamy Alfredo sauce with perfectly cooked pasta.',
        amount: 6.75,
        imageUrl:
            'https://stackfood-admin.6amtech.com/image-proxy?url=https://stackfood-admin.6amtech.com/storage/app/public/product/2021-08-21-6120e72547646.png',
      ),
    ];

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {

        return CustomFoodListCardWidget(
          imgUrl: foodItems[index % foodItems.length].imageUrl,
          title: foodItems[index % foodItems.length].name,
          description: foodItems[index % foodItems.length].shortDescription,
          amount: foodItems[index % foodItems.length].amount,
        );
      }, childCount: foodItems.length * 3),
    );
  }
}
