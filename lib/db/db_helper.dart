import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  Database? _database;

   Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB();
    return _database!;
  }


 Future<Database> _initDB() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String path = join(directory.path, 'mydatabase.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE DATABASETABLE(
            Id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT
          )
        ''');
      },
    );
  }

  Future<List<Map<String, dynamic>>> samedatastop(
      String name, String email) async {
    Database db = await database;

    return await db.query(
      'DATABASETABLE',
      where: 'name = ? AND email = ?',
      whereArgs: [name, email],
    );
  }


  insertdata(String name, String email)async{
     Database? db = await database;
   final check = await samedatastop(name, email);

     if (check.isNotEmpty) {
       return -1; // already exists
     }
     return await db.insert('DATABASETABLE', {
    'name' : name,
    'email' : email,
  });

   }

   readdata()async{
     Database? db = await database;
     return await db.query('DATABASETABLE');

   }
   deletedata(id)async{
     Database? db = await database;
     return await db.delete(
         'DATABASETABLE',
         where: 'id = ?',
         whereArgs: [id],

     );

   }
   updatedata(int id,String name, String email)async{
     Database? db = await database;
     return await db.update(
         'DATABASETABLE',
         {'name' : name,'email' : email},
         where: 'Id = ?',
         whereArgs: [id]);
   }
}

