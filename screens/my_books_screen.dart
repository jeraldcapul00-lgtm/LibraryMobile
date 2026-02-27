import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/book_provider.dart';

class MyBooksScreen extends StatelessWidget {
  const MyBooksScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final borrowed = context.watch<BookProvider>().borrowedBooks;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: borrowed.length,
      itemBuilder: (context, index) {
        final book = borrowed[index];
        final overdue =
            book.dueDate != null && book.dueDate!.isBefore(DateTime.now());
        return ListTile(
          title: Text(book.title),
          subtitle: Text(
            'Due: ${book.dueDate?.toLocal().toString().split(' ')[0]}',
            style: TextStyle(color: overdue ? Colors.red : null),
          ),
        );
      },
    );
  }
}
