import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String bookBox = 'books';

  static Future<void> init() async {
    await Hive.initFlutter();
    // open default boxes
    await Hive.openBox(bookBox);
  }

  static Box _box(String name) => Hive.box(name);

  static Future<void> saveBooks(List books) async {
    final box = _box(bookBox);
    final mapList = books.map((b) => b.toMap()).toList();
    await box.put('list', mapList);
  }

  static List loadBooks() {
    final box = _box(bookBox);
    final stored = box.get('list');
    if (stored is List) return stored;
    return [];
  }
}
