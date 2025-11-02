import 'package:expense_tracker_app_sqlite/business_logic/provider/transaction_provider.dart';
import 'package:expense_tracker_app_sqlite/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExpenseTrackerAppSQlite extends StatelessWidget {
  const ExpenseTrackerAppSQlite({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TransactionProvider(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen()),
    );
  }
}
