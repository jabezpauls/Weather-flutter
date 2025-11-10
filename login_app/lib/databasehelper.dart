import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'user.dart';

class DatabaseHelper {
  static Database? _database;
  static DatabaseHelper instance = DatabaseHelper._privateConstructor();

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, "users.db");
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        String sql =
            "CREATE TABLE users(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, email TEXT UNIQUE, password TEXT)";
        await db.execute(sql);
        // Insert sample users
        await db.insert('users', {
          'name': 'John Doe',
          'email': 'john@example.com',
          'password': 'password123',
        });
        await db.insert('users', {
          'name': 'Jane Smith',
          'email': 'jane@example.com',
          'password': 'pass456',
        });
        await db.insert('users', {
          'name': 'Admin User',
          'email': 'admin@example.com',
          'password': 'admin123',
        });
      },
    );
    return _database!;
  }

  Future<User?> loginUser(String email, String password) async {
    Database db = await instance.database;
    final records = await db.query(
      "users",
      where: "email = ? AND password = ?",
      whereArgs: [email, password],
    );
    if (records.isEmpty) {
      return null;
    }
    return User.fromMap(records.first);
  }

  Future<int> registerUser(User user) async {
    Database db = await instance.database;
    return await db.insert('users', {
      'name': user.name,
      'email': user.email,
      'password': user.password,
    });
  }

  Future<List<User>> getAllUsers() async {
    Database db = await instance.database;
    final records = await db.query("users");
    return records.map((record) => User.fromMap(record)).toList();
  }
}
