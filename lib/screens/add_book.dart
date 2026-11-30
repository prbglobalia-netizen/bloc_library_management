import 'package:bloc_library_management/bloc/book_bloc.dart';
import 'package:bloc_library_management/bloc/book_event.dart';
import 'package:bloc_library_management/model/book.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddBookScreen extends StatefulWidget {
  const
  AddBookScreen({super.key});

  @override
  State<AddBookScreen> createState() => _AddBookScreenState();
}

class _AddBookScreenState extends State<AddBookScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController authorController = TextEditingController();
  TextEditingController categoryController = TextEditingController();

  void addBook() {
    final book = Book(
      title: titleController.text,
      author: authorController.text,
      category: categoryController.text,
      isRead: false,
    );

    context.read<BookBloc>().add(AddBooks(book));

    Navigator.pop(context);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Book"),),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Book Title',
              ),
            ),   TextField(
              controller: authorController,
              decoration: InputDecoration(
                labelText: 'Book Author',
              ),
            ),   TextField(
              controller: categoryController,
              decoration: InputDecoration(
                labelText: 'Book category',
              ),
            ),

            ElevatedButton(onPressed: () => addBook(), child: Text("Add Book")),

          ],
        ),
      ),
    );
  }
}
