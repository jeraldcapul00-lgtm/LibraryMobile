import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/local_storage_service.dart';

class BookProvider extends ChangeNotifier {
  final List<Book> _books = [];

  List<Book> get allBooks => List.unmodifiable(_books);
  List<Book> get borrowedBooks => _books.where((b) => b.isBorrowed).toList();

  void _save() {
    try {
      LocalStorageService.saveBooks(_books);
    } catch (_) {}
  }

  void addBook(Book book) {
    _books.add(book);
    _save();
    notifyListeners();
  }

  void markBorrowed(String id) {
    final book = _books.firstWhere((b) => b.id == id);
    book.isBorrowed = true;
    book.dueDate = DateTime.now().add(const Duration(days: 14));
    _save();
    notifyListeners();
  }

  void markReturned(String id) {
    final book = _books.firstWhere((b) => b.id == id);
    book.isBorrowed = false;
    book.dueDate = null;
    _save();
    notifyListeners();
  }

  void loadSample() {
    _books.clear();
    final stored = LocalStorageService.loadBooks();
    if (stored.isNotEmpty) {
      for (var item in stored) {
        _books.add(Book.fromMap(Map<String, dynamic>.from(item)));
      }
    } else {
      _books.addAll([
        Book(id: '1', title: '1984', author: 'George Orwell', coverUrl: ''),
        Book(
          id: '2',
          title: 'To Kill a Mockingbird',
          author: 'Harper Lee',
          coverUrl: '',
        ),
      ]);
      _save();
    }
    notifyListeners();
  }
}
