import 'package:expense_tracker_app_sqlite/data/db_helper.dart';
import 'package:expense_tracker_app_sqlite/views/expense_add.dart';
import 'package:expense_tracker_app_sqlite/views/income_add.dart';
import 'package:flutter/material.dart';

class ExpenseIncomeAddScreen extends StatefulWidget {
  const ExpenseIncomeAddScreen({super.key});

  @override
  State<ExpenseIncomeAddScreen> createState() => _ExpenseIncomeAddScreenState();
}

class _ExpenseIncomeAddScreenState extends State<ExpenseIncomeAddScreen> {
  //------------ database er instance
  DBHelper? myDB;

  @override
  void initState() {
    super.initState();
    myDB = DBHelper.instance;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        //======================= App Bar Section ===============
        appBar: AppBar(
          //backgroundColor: Colors.blue,
          title: Text("Expense / Income Add"),
          centerTitle: true,
          bottom: TabBar(tabs: [Text("Expense"), Text("Income")]),
        ),

        //===================== Body Section ======================
        body: SafeArea(
          child: TabBarView(
            children: [
              ExpenseAdd(myDB: myDB!),
              IncomeAdd(myDB: myDB!),
            ],
          ),
        ),
      ),
    );
  }
}
