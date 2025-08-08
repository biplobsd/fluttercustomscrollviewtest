import 'dart:math';

import 'package:customscrollviewtest/widgets/custom_transactions_list_item_widget.dart';
import 'package:flutter/material.dart';

class RecentTransactionsWidget extends StatelessWidget {
  const RecentTransactionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: const Text(
                "Recent Transactions",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            );
          }

          return CustomTransactionsListItemWidget(
            isWithdraw: index.isEven,
            title: 'Transaction Title $index',
            description: 'Transaction Description $index',
            amount: Random().nextDouble() * 100,
          );
        },
        childCount: 21,
      ),
    );
  }
}
