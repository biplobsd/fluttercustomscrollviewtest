import 'package:customscrollviewtest/widgets/quick_actions_app_bar_widget.dart';
import 'package:customscrollviewtest/widgets/recent_transactions_widget.dart';
import 'package:customscrollviewtest/widgets/wallet_app_bar_widget.dart';
import 'package:customscrollviewtest/widgets/welcome_app_bar_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          WelcomeAppBarWidget(),
          WalletAppBarWidget(),
          QuickActionsAppBarWidget(),
          RecentTransactionsWidget(),
          SliverFillRemaining(),
        ],
      ),
    );
  }
}
