import 'package:flutter/material.dart';

class FoodListHeaderWidget extends StatelessWidget {
  const FoodListHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      toolbarHeight: 82,
      pinned: true,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      flexibleSpace: FlexibleSpaceBar(
        background: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "All Food Items",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Row(
                    children: [
                      IconButton.filledTonal(
                        onPressed: () {},
                        icon: Icon(Icons.search),
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            Colors.orange.shade100,
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            Colors.orange.shade800,
                          ),
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      IconButton.outlined(
                        onPressed: () {},
                        icon: Icon(Icons.menu),
                        style: ButtonStyle(
                          foregroundColor: WidgetStateProperty.all(
                            Colors.orange,
                          ),
                          side: WidgetStateProperty.all(
                            BorderSide(color: Colors.orange),
                          ),
                          shape: WidgetStateProperty.all(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  FilledButton.tonal(
                    style: ButtonStyle(
                      minimumSize: WidgetStateProperty.all(Size.zero),
                      padding: WidgetStateProperty.all(
                        EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      ),
                      shape: WidgetStateProperty.all(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    onPressed: () {},
                    child: Text("All", style: TextStyle(color: Colors.orange)),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Italian",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
