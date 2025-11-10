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
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: UpdateProductScreen(),
  ));
}

class UpdateProductScreen extends StatefulWidget {
  const UpdateProductScreen({super.key});
  @override
  State<UpdateProductScreen> createState() => _UpdateProductScreenState();
}

class _UpdateProductScreenState extends State<UpdateProductScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  String _statusMessage = "";
  int? _productId;

  @override
  void initState() {
    super.initState();
    _initializeDatabase();
  }

  Future<void> _initializeDatabase() async {
    await DatabaseHelper.instance.database;
  }

  Future<void> _searchProduct() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() {
        _statusMessage = "Please enter a city name.";
        _productId = null;
      });
      return;
    }

    final product =
        await DatabaseHelper.instance.searchProductByName(name);

    if (product == null) {
      setState(() {
        _statusMessage = "City weather data not found.";
        _productId = null;
        _quantityController.clear();
        _priceController.clear();
      });
    } else {
      setState(() {
        _productId = product.id;
        _quantityController.text = product.quantity.toString();
        _priceController.text = product.price.toString();
        _statusMessage = "Weather data loaded successfully.";
      });
    }
  }

  Future<void> _updateProduct() async {
    if (_productId == null) {
      setState(() {
        _statusMessage = "Please search for a city first.";
      });
      return;
    }

    final newQuantity = int.tryParse(_quantityController.text.trim());
    final newPrice = double.tryParse(_priceController.text.trim());

    if (newQuantity == null || newPrice == null) {
      setState(() {
        _statusMessage = "Please enter valid temperature and humidity.";
      });
      return;
    }

    await DatabaseHelper.instance.updateProduct(_productId!, newQuantity, newPrice);

    setState(() {
      _statusMessage = "Weather data updated successfully!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Weather Data"),
        backgroundColor: const Color.fromARGB(255, 187, 0, 78),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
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
              TextField(
                controller: _quantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Temperature (°C)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Humidity (%)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _updateProduct,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: const Text("Update"),
              ),
              const SizedBox(height: 20),
              Text(
                _statusMessage,
                style: TextStyle(
                    color: _statusMessage.contains("not") ||
                            _statusMessage.contains("Please")
                        ? Colors.red
                        : Colors.green,
                    fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
