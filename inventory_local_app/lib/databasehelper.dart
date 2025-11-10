import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'product.dart';

class DatabaseHelper {
  static Database? _database;
  static DatabaseHelper instance = DatabaseHelper._privateConstructor();

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, "inventory.db");
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        String sql = "CREATE TABLE products(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, quantity INTEGER, price INTEGER)";
        await db.execute(sql);
      },
    );
    return _database!;
  }

  Future<int> addProduct(Product product) async {
    Database db = await instance.database;
    return await db.insert('products', {
      'name': product.name,
      'quantity': product.quantity,
      'price': product.price,
    });
  }

  Future<List<Product>> getAllProducts() async {
    Database db = await instance.database;
    final records = await db.query("products");
    return records.map((record) => Product.fromMap(record)).toList();
  }

  Future<int> deleteProduct(int id) async {
    Database db = await instance.database;
    return await db.delete("products", where: "id = ?", whereArgs: [id]);
  }

  Future<int> updateProduct(Product product) async {
    Database db = await instance.database;
    return await db.update(
      "products",
      product.toMap(),
      where: "id = ?",
      whereArgs: [product.id],
    );
  }
}
