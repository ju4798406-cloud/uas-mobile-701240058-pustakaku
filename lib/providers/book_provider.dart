import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../services/database_helper.dart';

class BookProvider with ChangeNotifier {
  List<Book> _books = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedFilter = 'Semua';

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get selectedFilter => _selectedFilter;

  List<Book> get books {
    return _books.where((book) {
      final q = _searchQuery.toLowerCase();
      final matchesSearch = book.title.toLowerCase().contains(q) ||
          book.author.toLowerCase().contains(q);

      if (_selectedFilter == 'Dipinjam') {
        return matchesSearch && book.isBorrowed;
      } else if (_selectedFilter != 'Semua') {
        return matchesSearch && book.status == _selectedFilter;
      }
      return matchesSearch;
    }).toList();
  }

  int get totalBooks => _books.length;
  int get borrowedBooks => _books.where((b) => b.isBorrowed).length;
  int get completedBooks => _books.where((b) => b.status == 'Selesai').length;

  Future<void> loadBooks() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _books = await DatabaseHelper.instance.getAllBooks();
    } catch (e) {
      _errorMessage = 'Gagal memuat data buku: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  Future<void> addBook(Book book) async {
    await DatabaseHelper.instance.insertBook(book);
    await loadBooks();
  }

  Future<void> updateBook(Book book) async {
    await DatabaseHelper.instance.updateBook(book);
    await loadBooks();
  }

  Future<void> deleteBook(int id) async {
    await DatabaseHelper.instance.deleteBook(id);
    await loadBooks();
  }
}
