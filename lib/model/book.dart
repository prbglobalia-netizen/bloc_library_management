class Book {
  final int? id;
  final String title;
  final String author;
  final String category;
  final bool isRead;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.isRead,
  });

  Map<String,dynamic> toMap(){
    return{
      'id' :  id,
      'title' : title,
      'author' : author,
      'category' : category,
      'is_read' : isRead?1:0,
    };
  }

  factory Book.fromMap(Map<String,dynamic> map){
    return Book(
      id: map['id'] as int?,
      title: map['title'] as String,
      author: map['author'] as String,
      category: map['category'] as String,
      isRead: map['is_read'] == 1,
    );
  }
}