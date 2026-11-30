import 'package:bloc_library_management/bloc/book_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/book_bloc.dart';
import '../model/book.dart';

class UpdateBook extends StatefulWidget {

  const UpdateBook({super.key, required Book book});


  @override
  State<UpdateBook> createState() => _UpdateBookState();
}

class _UpdateBookState extends State<UpdateBook> {
  TextEditingController titleController = TextEditingController();
  TextEditingController authorController = TextEditingController();
  TextEditingController categoryController = TextEditingController();

  void updateBookDetail() {
    final book = Book(
      title: titleController.text,
      author: authorController.text,
      category: categoryController.text,
      isRead: false,
    );

    context.read<BookBloc>().add(EditBooks(book));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Books")),
      body: Column(
        children: [
          TextField(
            controller: titleController,
            decoration: InputDecoration(labelText: 'Book Title'),
          ),
          TextField(
            controller: authorController,
            decoration: InputDecoration(labelText: 'Author'),
          ),
          TextField(
            controller: categoryController,
            decoration: InputDecoration(labelText: 'Category'),
          ),

          ElevatedButton(onPressed: ()=> updateBookDetail(), child: Text("Update Details")),
        ],
      ),
    );
  }
}
