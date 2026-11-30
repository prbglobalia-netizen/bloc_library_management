import 'package:bloc_library_management/bloc/book_bloc.dart';
import 'package:bloc_library_management/repository/book_repository.dart';
import 'package:bloc_library_management/screens/book_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/book_event.dart';
import 'database/database_helper.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => BookBloc(BookRepository(DatabaseHelper.instance,))..add(LoadBooks()),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const BookScreen());
  }
}






