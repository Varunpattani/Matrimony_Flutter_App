import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class MyDatabase{
  Future<Database> initDatabase() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path,'cureOption.db');
    var db = await openDatabase(path,onCreate: (db, version) async{
      await db.execute('''
     CREATE TABLE UserData (
            user_id INTEGER PRIMARY KEY AUTOINCREMENT,
            fullName TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            mo TEXT NOT NULL UNIQUE,
            dob TEXT NOT NULL,
            city TEXT NOT NULL,
            gender TEXT NOT NULL,
            isFav INTEGER DEFAULT 0,
            hobb TEXT NOT NULL,
          )
     ''');
    },onUpgrade: (db, oldVersion, newVersion) {

    },version: 1);
    return db;
  }
  Future<List<Map<String,dynamic>>> selectAllData() async{
    Database db = await initDatabase();
    return await db.rawQuery("select * from UserData");
  }
  Future<void> insertData(Map<String,dynamic> data) async{
    Database db = await initDatabase();
    int id = await db.insert("UserData", data);
  }
  Future<int> updateData(Map<String, dynamic> data) async {
    final db = await initDatabase();

    print("********* $data");

    return await db.update(
      'UserData',
      data,
      where: 'user_id = ?',
      whereArgs: [data['user_id']],
    );
  }

  Future<void> deleteData(int user_id) async{
    Database db = await initDatabase();
    int id = await db.delete("UserData",where:"user_id = ?",whereArgs: [user_id]);
  }
  // Future<void> updateIsFav(Map<String, dynamic> user, int isFav) async {
  //   Database db = await initDatabase();
  //   int id = await db.update("UserData", {"isFav": isFav},
  //       where: "user_id = ?", whereArgs: [user["user_id"]]);
  // }
  Future<void> updateIsFav(Map<String, dynamic> user, bool newIsFav) async {
    final db = await initDatabase();

    await db.update(
      'UserData',
      {'isFav': newIsFav ? 1 : 0},
      where: 'user_id = ?',
      whereArgs: [user['user_id']],
    );
  }



}