import 'package:bloc_library_management/bloc/book_bloc.dart';
import 'package:bloc_library_management/bloc/book_state.dart';
import 'package:bloc_library_management/screens/update_book.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'add_book.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: Text("Library Management"),

      ),
      body: BlocBuilder<BookBloc,BookState>(builder: (context, state) {

        if(state is BookLoading){
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if(state is BookLoaded){
          return  ListView.builder(
            itemCount: state.books.length,
            itemBuilder: (context, index) {

              final book = state.books[index];
              return ListTile(
                title: Text(book.title),

                subtitle: Text(
                  '${book.author} • ${book.category}',
                ),

                trailing: IconButton(
                  icon: const Icon(Icons.edit),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => UpdateBook(book : book),
                      ),
                    );
                  },
                ),
              );
          },);
        }
        if(state is BookError){

          return Center(
            child: Text(state.message),
          );
        }

        return  Center(
          child: Text("No Books"),
        );
      },),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddBookScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );

  }

}
