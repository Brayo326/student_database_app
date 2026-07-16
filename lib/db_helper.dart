import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  Future<Database>get database async {
    if(_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }
  initDb() async{
    String path = join(await getDatabasesPath(), "students.db");
    return await openDatabase(path, version:1, onCreate: (db, version) async{
      await db.execute(
        "CREATE TABLE Students("
            "StudentID INTEGER PRIMARY KEY AUTOINCREMENT,"
            "Name TEXT,"
            "Course TEXT,"
            "Year INTEGER,"
            "PhoneNumber TEXT"
      );
    });
  }
  Future<int> insertStudent(Map<String, dynamic> student) async {
    final db = await database;
    return await db.insert("Students", student);
  }
  Future<List<Map<String, dynamic>>> getStudents() async {
    final db = await database;
    return await db.query("Students");
  }
}