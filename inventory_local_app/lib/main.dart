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
    title: "Weather Data Tracker",
    home: ProductScreen(),
  ));
}

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final _formkey = GlobalKey<FormState>();
  final _namecontroller = TextEditingController();
  final _quantitycontroller = TextEditingController();
  final _pricecontroller = TextEditingController();
  String _status = "";
  List<Product> products = [];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final loadedProducts = await DatabaseHelper.instance.getAllProducts();
    setState(() {
      products = loadedProducts;
    });
  }

  Future<void> _addProduct() async {
    if (_formkey.currentState!.validate()) {
      Product newProduct = Product(
        name: _namecontroller.text,
        quantity: int.parse(_quantitycontroller.text),
        price: int.parse(_pricecontroller.text),
      );
      await DatabaseHelper.instance.addProduct(newProduct);
      _namecontroller.clear();
      _quantitycontroller.clear();
      _pricecontroller.clear();
      setState(() {
        _status = "Data saved";
      });
      await _loadProducts();
    }
  }

  double getTotal(List<Product> records) {
    double sum = 0;
    for (var product in records) {
      sum += (product.quantity * product.price);
    }
    return sum;
  }

  Future<void> _deleteProduct(int id) async {
    await DatabaseHelper.instance.deleteProduct(id);
    await _loadProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Weather Data Tracker"),
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SingleChildScrollView(
              child: Form(
                key: _formkey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _namecontroller,
                      decoration: InputDecoration(
                        labelText: "Enter city name",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? "Please enter the city name!!"
                          : null,
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _quantitycontroller,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter temperature (°C)",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? "Please enter the temperature!!"
                          : null,
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: _pricecontroller,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter humidity (%)",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? "Please enter the humidity!!"
                          : null,
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _addProduct,
                      child: Text("Save Details"),
                    ),
                    SizedBox(height: 10),
                    Text(_status, style: TextStyle(color: Colors.green))
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: products.isEmpty
                  ? Center(child: Text("No weather data found"))
                  : Column(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              final prod = products[index];
                              return ListTile(
                                title: Text(prod.name),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                        "Temp: ${prod.quantity.toString()}°C Humidity: ${prod.price.toString()}%"),
                                    if (prod.quantity < 5)
                                      const Text("Very Cold!",
                                          style:
                                              TextStyle(color: Colors.red)),
                                  ],
                                ),
                                trailing: IconButton(
                                  icon: Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    _deleteProduct(prod.id!);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Total Weather Index: ${getTotal(products).toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        )
                      ],
                    ),
            )
          ],
        ),
      ),
    );
  }
}
