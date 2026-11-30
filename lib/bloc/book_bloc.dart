import 'package:bloc_library_management/bloc/book_state.dart';
import 'package:bloc_library_management/repository/book_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_library_management/bloc/book_event.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final BookRepository bookRepository;

  BookBloc(this.bookRepository) : super(BookInitial()) {
    on<LoadBooks>(_loadBooks);
    on<AddBooks>(_addBooks);
     on<EditBooks>(_editBooks);
  }

  Future<void> _loadBooks(LoadBooks event, Emitter< BookState> emit) async {
    emit(BookLoading());
    try {
      final books = await bookRepository.getBooks();
      emit(BookLoaded(books!));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }

  Future<void> _addBooks(AddBooks event, Emitter<BookState> emit) async {
    try {
      await bookRepository.addBook(event.book);

      final books = await bookRepository.getBooks();
      emit(BookLoaded(books!));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }


  Future<void> _editBooks(
      EditBooks event,
      Emitter<BookState> emit
      )async {
    try{
      await bookRepository.editBook(event.book);
      final books = await bookRepository.getBooks();
      emit(BookLoaded(books!));
    }
    catch(e){
      emit(BookError(e.toString()));
    }
  }

}
