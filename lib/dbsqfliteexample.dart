import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:untitled1/stethoscope.dart';
class DbSqfliteExample {

  static Future<Database> databaseStethoscope() async{
    return await openDatabase(
      join(await getDatabasesPath(),'dbexample.db'),
      version: 1,
      onCreate: (db,version){
        db.execute("""
        create table stethoscopetable(
        id integer primary key autoincrement,
        brand text,
        price integer
        )
        """);
      }
    );
  }

static Future<int> addStethoscope(Stethoscope stethoscope) async{
    final database=await DbSqfliteExample.databaseStethoscope();
    return await database.insert("stethoscopetable",
        stethoscope.toMap(),
    conflictAlgorithm: ConflictAlgorithm.replace);
}

static Future<List<Stethoscope>> getAllStethoscope() async{
    final db= await DbSqfliteExample.databaseStethoscope();
    List<Map<String,Object?>> stethoscopelist= await db.query("stethoscopetable");
    List<Stethoscope> allStethoscope=[];
    for(var st in stethoscopelist)
      {
        allStethoscope.add(
          Stethoscope(id:st['id'] as int,
              brand:st['brand'] as String ,
              price: st['price'] as int)
        );
      }
    return allStethoscope;
}

}