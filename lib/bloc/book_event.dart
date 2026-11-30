import '../model/book.dart';

abstract class BookEvent {}

class LoadBooks extends BookEvent{}


class AddBooks extends BookEvent{
  final Book book;

  AddBooks(this.book);
}
class EditBooks extends BookEvent{
  final Book  book;

  EditBooks(this.book);
}