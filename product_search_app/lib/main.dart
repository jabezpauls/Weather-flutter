import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite/sqflite.dart';
import 'dart:io';
import 'product.dart';
import 'databasehelper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: "Weather Search",
    home: ProductSearchScreen(),
  ));
}

class ProductSearchScreen extends StatefulWidget {
  const ProductSearchScreen({super.key});
  @override
  State<ProductSearchScreen> createState() => _ProductSearchScreenState();
}

class _ProductSearchScreenState extends State<ProductSearchScreen> {
  final TextEditingController _nameController = TextEditingController();
  String _statusMessage = "";
  Product? _productData;

  @override
  void initState() {
    super.initState();
    _initializeDatabase();
  }

  Future<void> _initializeDatabase() async {
    await DatabaseHelper.instance.database;
    // Populate sample data on first run
    await _loadSampleData();
  }

  Future<void> _loadSampleData() async {
    await DatabaseHelper.instance.populateSampleData();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Sample weather data loaded successfully!")),
    );
  }

  Future<void> _searchProduct() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() {
        _statusMessage = "Please enter a city name.";
        _productData = null;
      });
      return;
    }

    final product = await DatabaseHelper.instance.searchProductByName(name);

    if (product == null) {
      setState(() {
        _statusMessage = "City weather data not found";
        _productData = null;
      });
    } else {
      setState(() {
        _statusMessage = "";
        _productData = product;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather Search using Local SQLite"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Enter city name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _searchProduct,
              child: const Text("Search"),
            ),
            const SizedBox(height: 20),
            const Text(
              "Available Cities: Laptop, Mouse, Keyboard, Monitor, USB Cable, Headphones, Webcam, Microphone, SSD, RAM",
              style: TextStyle(fontSize: 12, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            if (_statusMessage.isNotEmpty)
              Text(
                _statusMessage,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            if (_productData != null) ...[
              SizedBox(
                width: double.infinity,
                child: Card(
                  margin: const EdgeInsets.only(top: 20),
                  elevation: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("City: ${_productData!.name}",
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 10),
                        Text("Temperature: ${_productData!.quantity}°C"),
                        const SizedBox(height: 8),
                        Text("Humidity: ${_productData!.price}%"),
                        const SizedBox(height: 10),
                        if (_productData!.quantity < 5)
                          const Text(
                            "Very Cold!",
                            style: TextStyle(color: Colors.red, fontSize: 16),
                          ),
                      ],
                    ),
                  ),
                ),
              )
            ],sing Local SQLite
          ],
        ),
      ),
    );
  }
}
