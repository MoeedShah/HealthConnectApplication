import 'dart:io';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static const _dbFileName = 'app.db';

  // Copies the bundled DB from assets/db/app.db on first run
  static Future<void> ensureDbIsReady() async {
    final databasesPath = await getDatabasesPath();
    final dbPath = join(databasesPath, _dbFileName);

    if (await File(dbPath).exists()) return; // already copied

    // load from assets
    final data = await rootBundle.load('assets/db/$_dbFileName');
    final bytes = data.buffer.asUint8List();

    // make sure folder exists
    await Directory(dirname(dbPath)).create(recursive: true);

    // write DB file
    await File(dbPath).writeAsBytes(bytes, flush: true);
  }

  // Open database
  static Future<Database> openDb() async {
    final path = join(await getDatabasesPath(), _dbFileName);
    return openDatabase(path);
  }

  // Example query
  static Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await openDb();
    return db.query('users', orderBy: 'id');
  }
}
