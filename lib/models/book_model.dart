class Book {
  final int? id;
  final String title;
  final String author;
  final String category;
  final String status;
  final bool isBorrowed;
  final String? borrowerName;
  final String notes;

  Book({
    this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.status,
    this.isBorrowed = false,
    this.borrowerName,
    this.notes = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'category': category,
      'status': status,
      'isBorrowed': isBorrowed ? 1 : 0,
      'borrowerName': borrowerName,
      'notes': notes,
    };
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'] as int?,
      title: map['title'] as String,
      author: map['author'] as String,
      category: map['category'] as String,
      status: map['status'] as String,
      isBorrowed: (map['isBorrowed'] as int? ?? 0) == 1,
      borrowerName: map['borrowerName'] as String?,
      notes: (map['notes'] as String?) ?? '',
    );
  }
}
