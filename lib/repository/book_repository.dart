import 'package:bloc_library_management/database/database_helper.dart';
import 'package:bloc_library_management/model/book.dart';

class BookRepository {

  final DatabaseHelper databaseHelper;

  BookRepository(this.databaseHelper);

  Future<List<Book>?> getBooks()async{

    final db =await  databaseHelper.database;

    final result = await db?.query('books',orderBy: 'id DESC');

    return result?.map((e) => Book.fromMap(e)).toList();
  }

  Future<void> addBook(Book book) async {
    final db = await databaseHelper.database;

    await db?.insert(
      'books',
      book.toMap(),
    );
  }

  Future<void>  editBook(Book book)async{
    final db = await databaseHelper.database;

    await db?.update('books' ,book.toMap(),where: 'id = ?',whereArgs: [book.id],);
  }

  Future<void>  editedBook(Book book)async{
    final db = await databaseHelper.database;

    await db?.update('books' ,book.toMap(),where: 'id = ?',whereArgs: [book.id],);
  }



}