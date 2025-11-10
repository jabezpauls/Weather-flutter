import 'package:flutter/material.dart';
import 'expense_data_model.dart';
class ExpenseResultScreen extends StatelessWidget {
  const ExpenseResultScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final expense = ModalRoute.of(context)!.settings.arguments as Expense;
    final double balance = expense.income -
        (expense.rent_emi + expense.food + expense.transport + expense.other);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather Report Screen"),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,     ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.money),
                title: const Text("Temperature"),
                subtitle: Text("${expense.income}°C"),  ),  ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.house),
                title: const Text("Humidity"),
                subtitle: Text("${expense.rent_emi}%"),      ),    ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.food_bank),
                title: const Text("Wind Speed"),
                subtitle: Text("${expense.food} km/h"),  ),  ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.train),
                title: const Text("Precipitation"),
                subtitle: Text("${expense.transport} mm"),  ),  ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.menu_book),
                title: const Text("Pressure"),
                subtitle: Text("${expense.other} hPa"),  ),),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.book_online_rounded),
                title: const Text("Weather Index:"),
                subtitle: balance > 0 ? Text("Index: ${balance.toStringAsFixed(2)}",style: const TextStyle(color:Colors.green),):
                      Text("Index: ${balance.toStringAsFixed(2)}",style: const TextStyle(color: Colors.red),),
                trailing: balance > 0? Text(  "Good Weather",  style: const TextStyle(color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 15      ),)  : Text(  "Warning: Severe Weather",
          style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 15
                        ),  ),
              ),),  ],
        ),
      ),
    );
  }
}
