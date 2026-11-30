import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {

  static final DatabaseHelper instance = DatabaseHelper._internal();

  DatabaseHelper._internal();
  Database? _database;

  Future<Database?>  get database async{

    if(_database!=null){
      return _database;
    }

    _database = await _initDatabase();
    return _database;
  }

  Future<Database> _initDatabase()async{

    final datatabasePath = await getDatabasesPath();

    final path = join(datatabasePath,'library.db');

    return await openDatabase(path,version: 1,onCreate: _onCreate );
  }

  Future<void> _onCreate(
      Database db,
      int version
      )async{

    await db.execute('''
    CREATE TABLE books(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      author TEXT NOT NULL,
      category TEXT NOT NULL,
      is_read INTEGER NOT NULL
    )
    ''');
  }



}