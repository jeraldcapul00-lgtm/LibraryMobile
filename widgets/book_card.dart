import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/book.dart';
import '../providers/book_provider.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final bool compact;

  const BookCard({Key? key, required this.book, this.compact = false})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.read<BookProvider>();
    final borrowed = book.isBorrowed;

    Widget cover = Container(
      height: compact ? 80 : 160,
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade50,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Center(
        child: Icon(Icons.menu_book, size: 40, color: Colors.blueGrey),
      ),
    );

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: compact
            ? Row(
                children: [
                  SizedBox(width: 100, child: cover),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          book.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          book.author,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            if (borrowed)
                              const Chip(
                                label: Text('Borrowed'),
                                backgroundColor: Colors.orangeAccent,
                              )
                            else
                              const SizedBox(),
                            const Spacer(),
                            ElevatedButton(
                              onPressed: () {
                                if (borrowed) {
                                  provider.markReturned(book.id);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Book returned'),
                                    ),
                                  );
                                } else {
                                  provider.markBorrowed(book.id);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Book borrowed successfully',
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Text(borrowed ? 'Return' : 'Borrow'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(width: double.infinity, child: cover),
                  const SizedBox(height: 12),
                  Text(
                    book.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(book.author, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (borrowed) ...[
                        const Chip(
                          label: Text('Borrowed'),
                          backgroundColor: Colors.orangeAccent,
                        ),
                        const SizedBox(width: 8),
                        if (book.dueDate != null)
                          Text(
                            'Due ${book.dueDate!.toLocal().toString().split(' ')[0]}',
                            style: const TextStyle(color: Colors.red),
                          ),
                      ],
                      const Spacer(),
                      ElevatedButton(
                        onPressed: () {
                          if (borrowed) {
                            provider.markReturned(book.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Book returned')),
                            );
                          } else {
                            provider.markBorrowed(book.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Book borrowed successfully'),
                              ),
                            );
                          }
                        },
                        child: Text(borrowed ? 'Return' : 'Borrow'),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
