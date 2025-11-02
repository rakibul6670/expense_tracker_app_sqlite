import 'package:expense_tracker_app_sqlite/business_logic/provider/transaction_provider.dart';
import 'package:expense_tracker_app_sqlite/data/db_helper.dart';
import 'package:expense_tracker_app_sqlite/screens/expense_income_add_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   Future.microtask(() {
  //     context.read<TransactionProvider>().transactionList;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //==================== AppBar Section ======================
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "Expense Tracker App",
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
        centerTitle: true,
      ),

      //===================== Body Section ========================
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            children: [
              //----------------------Balance Count Section ----------------
              Text("Balance",style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),),

              SizedBox(height: 10,),

              Text("\$123",style: TextStyle(
                fontSize: 24,
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),),

              SizedBox(height: 20),

              //------------------------ transaction list --------------
              Consumer<TransactionProvider>(
                builder: (context, provider, child) {
                  return provider.transactionList.isEmpty
                      ? Center(child: Text("Transactoin not found!"))
                      : ListView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: provider.transactionList.length,
                          itemBuilder: (context, index) {

                            final data = provider.transactionList[index];
                            final isExpense = data[DBHelper.transactionType] == "expense" ? true:false;
                            return ListTile(
                                leading: CircleAvatar(backgroundColor: isExpense? Colors.red: Colors.green,),
                                title: Text(data[DBHelper.transactionTitle]),
                                subtitle:Text(data[DBHelper.transactionDesc]),
                                trailing: Text("\$${data[DBHelper.transactionTotal]}",),

                            );
                          },
                        );
                },

              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ExpenseIncomeAddScreen()),
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),

    );
  }
}
