import 'package:flutter/material.dart';
import 'expense_details_screen.dart';
import 'expense_result_screen.dart';
void main() {
  runApp(MaterialApp(
    title:"Student Mark Calculation",
    initialRoute: '/',
    routes:{
      '/':(context)=>ExpenseScreen(),
      '/result':(context)=>ExpenseResultScreen()
    },  ));
}
