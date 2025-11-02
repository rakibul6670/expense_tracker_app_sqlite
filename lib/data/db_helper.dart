import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  //--------------- Singleton Pattern ---------------
  DBHelper._privateConstructor();

  static DBHelper instance = DBHelper._privateConstructor();

  //------------------ Database variable ------------------
  Database? myDB;

  //------------------ Table category (Column) data -------
  static final String tableName = "transaction_table";
  static final String transactionSNo = "s_no";
  static final String transactionTitle = "transactionTitle";
  static final String transactionDesc = "transactionDesc";
  static final String transactionTotal = "transactionTotal";
  static final String transactionDate = "transactionDate";
  static final String transactionType = "transactionType";

  //====================== GetDB =======================
  Future<Database> getDB() async {
    //------database empty hole database open korbe -----
    return myDB ??= await openDB();
  }

  //================== OpenDB ============================
  Future<Database> openDB() async {
    Directory appDocumentDirectory = await getApplicationDocumentsDirectory();

    //String appPath = join(appDocumentDirectory.path, "taskDB.db");
    String appPath = join(appDocumentDirectory.path, "transactions.db");

    return await openDatabase(
      appPath,
      version: 1,
      onCreate: (Database db, int version) {
        //----------- here we create table -----------
        db.execute(
          "create table $tableName ($transactionSNo integer primary key autoincrement , $transactionTitle text , $transactionDesc text,$transactionDate text , $transactionTotal integer,$transactionType text)",
        );
        //------- we can multiple table create ---------
      },
    );
  }

  //================= addTaskInDB ==================
  Future<bool> addTransactionDB(Map<String, dynamic> addTransactionMap) async {
    Database db = await getDB();

    //-------------- data add in local storage without SQL query ---------
    int insertEffected = await db.insert(tableName, addTransactionMap);
    return insertEffected > 0;
  }

  //================= update Task In DB ==================
  Future<bool> updateTransactionDB(
    Map<String, dynamic> addTransactionkMap,
    int taskId,
  ) async {
    Database db = await getDB();

    //-------------- data update in local storage without SQL query ---------
    int updateEffected = await db.update(
      tableName,
      addTransactionkMap,
      where: '$transactionSNo = ?',
      whereArgs: [taskId],
    );
    return updateEffected > 0;
  }

  //================= Delete Task In DB ==================
  Future<bool> deleteTransactionDB(int taskId) async {
    Database db = await getDB();

    //-- data delete in local storage without SQL query ---------
    int deleteEffected = await db.delete(
      tableName,
      where: '$transactionSNo = ?',
      whereArgs: [taskId],
    );
    return deleteEffected > 0;
  }

  //================= get All Task from DB ==================
  Future<List<Map<String, dynamic>>> getAllTransaction() async {
    Database db = await getDB();

    //-- data get from local storage without SQL query ---------
    List<Map<String, dynamic>> getEffected = await db.query(tableName);
    return getEffected;
  }
}
