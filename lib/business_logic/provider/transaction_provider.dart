import 'package:expense_tracker_app_sqlite/data/db_helper.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

class TransactionProvider extends ChangeNotifier {
  Logger logger = Logger();

  //---------------------- Expense Controller --------------
  final TextEditingController expenseDateTEController = TextEditingController();
  final TextEditingController expenseTitleTEController =
      TextEditingController();
  final TextEditingController expenseDescripotionTEController =
      TextEditingController();
  final TextEditingController expenseTotalTEController =
      TextEditingController();

  //----------------------Income Controller --------------
  final TextEditingController incomeDateTEController = TextEditingController();
  final TextEditingController incomeTitleTEController = TextEditingController();
  final TextEditingController incomeDescripotionTEController =
      TextEditingController();
  final TextEditingController incomeTotalTEController = TextEditingController();

  //------------------ form key --------------
  final expenseFormKey = GlobalKey<FormState>();
  final incomeFormKey = GlobalKey<FormState>();

  //------------------- Transaction data list ------
  List<Map<String, dynamic>> transactionList = [];

  //================== Get Transection ===============
  Future getTransation(DBHelper myDB) async {
    try {
      transactionList = await myDB.getAllTransaction();
      debugPrint("Transection get Successful");
      logger.i("Transection get Successful");
      notifyListeners();
    } catch (e) {
      debugPrint("Transection get failed!$e");
      logger.e("Transection get failed!$e");
    }
  }

  //=================== add ExpenseTransaction ================
  Future addExpense(DBHelper myDB) async {
    try {
      Map<String, dynamic> addTransactionMap = {
        DBHelper.transactionTitle: expenseTitleTEController.text,
        DBHelper.transactionDate: expenseDateTEController.text,
        DBHelper.transactionDesc: expenseDescripotionTEController.text,
        DBHelper.transactionTotal: expenseTotalTEController.text,
        DBHelper.transactionType: "expense",
      };

      await myDB.addTransactionDB(addTransactionMap);
      logger.i("Transection add Successful");
      notifyListeners();
      clearExpenseField();

    } catch (e) {
      debugPrint("Expense Add failed!$e");
      logger.e("Expense Add failed!$e");
    }
  }

  //=================== add Income Tansaction ================
  Future addIncome(DBHelper myDB) async {
    try {
      Map<String, dynamic> addTransactionMap = {
        DBHelper.transactionTitle: incomeTitleTEController.text,
        DBHelper.transactionDate: incomeDateTEController.text,
        DBHelper.transactionDesc: incomeDescripotionTEController.text,
        DBHelper.transactionTotal: incomeTotalTEController.text,
        DBHelper.transactionType: "income",
      };

      await myDB.addTransactionDB(addTransactionMap);
      notifyListeners();
    } catch (e) {
      debugPrint("Expense Add failed!");
    }
  }

  void clearExpenseField() {
    expenseDateTEController.clear();
    expenseTitleTEController.clear();
    expenseDescripotionTEController.clear();
    expenseTotalTEController.clear();
  }

  void clearIncomeField() {
    incomeDateTEController.clear();
    incomeTitleTEController.clear();
    incomeDescripotionTEController.clear();
    incomeTotalTEController.clear();
  }
}
