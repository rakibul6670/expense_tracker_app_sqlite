import 'package:expense_tracker_app_sqlite/business_logic/provider/transaction_provider.dart';
import 'package:expense_tracker_app_sqlite/data/db_helper.dart';
import 'package:expense_tracker_app_sqlite/widgets/transaction_form.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class IncomeAdd extends StatefulWidget {
  final DBHelper myDB;

  const IncomeAdd({super.key, required this.myDB});

  @override
  State<IncomeAdd> createState() => _IncomeAddState();
}

class _IncomeAddState extends State<IncomeAdd> {
  @override
  Widget build(BuildContext context) {
    return Consumer<TransactionProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: TransactionForm(
            dateTEController: provider.incomeDateTEController,
            titleTEController: provider.incomeTitleTEController,
            descriptionTEController: provider.incomeDescripotionTEController,
            totalTEController: provider.incomeTotalTEController,
            onPressed: () async {
              await provider.addIncome(widget.myDB);
              await provider.getTransation(widget.myDB);
            },
            buttonName: "Add Income",
            formKey: provider.incomeFormKey,
          ),
        );
      },
    );
  }
}
