import 'package:expense_tracker_app_sqlite/business_logic/provider/transaction_provider.dart';
import 'package:expense_tracker_app_sqlite/data/db_helper.dart';
import 'package:expense_tracker_app_sqlite/widgets/transaction_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ExpenseAdd extends StatefulWidget {
  final DBHelper myDB;

  const ExpenseAdd({super.key, required this.myDB});

  @override
  State<ExpenseAdd> createState() => _ExpenseAddState();
}

class _ExpenseAddState extends State<ExpenseAdd> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TransactionProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: TransactionForm(
            dateTEController: provider.expenseDateTEController,
            titleTEController: provider.expenseTitleTEController,
            descriptionTEController: provider.expenseDescripotionTEController,
            totalTEController: provider.expenseTotalTEController,
            onPressed: () async {
              await provider.addExpense(widget.myDB);
              await provider.getTransation(widget.myDB);
            },
            buttonName: "Add Expense",
            formKey: provider.expenseFormKey,
          ),
        );
      },
    );
  }
}
