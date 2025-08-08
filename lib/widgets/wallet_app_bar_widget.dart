
import 'package:flutter/material.dart';

class WalletAppBarWidget extends StatelessWidget {
  const WalletAppBarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 200,
      backgroundColor: Colors.deepPurple,
      floating: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: EdgeInsets.all(20),
        centerTitle: false,
        title: Text(
          "Wallet",
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        background: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "\$5,000.00",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "Current Balance",
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
