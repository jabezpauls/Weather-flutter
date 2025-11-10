import 'package:flutter/material.dart';
import 'package:product_inventory_app/databasehelper.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'dart:io';
import 'product.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
  runApp(const MyApp());}
class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();}
class _MyAppState extends State<MyApp> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _priceController = TextEditingController();
  List<Product> _products = [];
  @override
  void initState() {
    super.initState();
    _showAllProducts(); }
  Future<void> _showAllProducts() async {
    final products = await DatabaseHelper.instance.readAllProducts();
    setState(() {
      _products = products;
    });}
  double getTotalStockValue() {
  return _products.fold(
    0,
    (sum, product) => sum + (product.quantity * product.price),
  );}
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Weather Data Tracker",
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 243, 242, 225),
        appBar: AppBar(
          title: const Text("Weather Data Tracker"),
          backgroundColor: const Color.fromARGB(255, 255, 175, 2),  ),
        body: Container(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                      labelText: "Enter city name", border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the city name";}
                    return null;
                  },),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Enter temperature (°C)", border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the temperature";
                    }return null;
                  },),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: "Enter humidity (%)", border: OutlineInputBorder()),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter the humidity";}
                    return null;},),
                const SizedBox(height: 10),
                Builder(
                  builder: (context) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 255, 132, 31),
                        foregroundColor: Colors.black,  ),
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          String name = _nameController.text;
                          int quanity = int.parse(_quantityController.text);
                          double price = double.parse(_priceController.text);
                          Product product =  Product(name: name, quantity: quanity, price: price);
                          await DatabaseHelper.instance.insertProduct(product);
                          await _showAllProducts();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text("Weather Data Saved")),
                          );
                          _nameController.clear();
                          _quantityController.clear();
                          _priceController.clear();
                        }},
                      child: const Text("Add Data"),
                    );},),
                const SizedBox(height: 10),
                Expanded(
                  child: _products.isEmpty
                      ? const Center(child: Text("No weather data found"))
                      : ListView.builder(
                          itemCount: _products.length,
                          itemBuilder: (context, index) {
                            final product = _products[index];
                            return ListTile(
                              leading: CircleAvatar(
                                child: Text(product.name[0]),
                                backgroundColor: product.quantity<5?Colors.red:Colors.blue,  ),
                              title: Text(product.name),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                    Text("Temp: ${product.quantity}°C, Humidity: ${product.price}%"),
                                    if (product.quantity<5)
                                      const Text("Very Cold!", style: TextStyle(color:Colors.red)),
                                  ],  ),  );},),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child:Text(
                    "Total Weather Index: ${getTotalStockValue()}",
                    style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16),
                  ), ),
              ],),),),),  );}}
