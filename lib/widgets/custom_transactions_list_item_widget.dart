import 'package:flutter/material.dart';

class CustomTransactionsListItemWidget extends StatelessWidget {
  final bool isWithdraw;
  final String title;
  final String description;
  final double amount;

  const CustomTransactionsListItemWidget({
    super.key,
    required this.isWithdraw,
    required this.title,
    required this.description,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5.0),
      child: Card(
        elevation: 0.5,
        child: ListTile(
          title: Text(title),
          leading: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(
              isWithdraw ? Icons.arrow_downward : Icons.arrow_upward,
              color: isWithdraw ? Colors.red : Colors.green,
            ),
          ),
          subtitle: Text(description),
          trailing: Text(
            "${isWithdraw ? '-' : '+'} ${amount.toStringAsFixed(2)}",
            style: TextStyle(
              color: isWithdraw ? Colors.red : Colors.green,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}
