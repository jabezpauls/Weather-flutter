import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(MyApp());}
class MyApp extends StatefulWidget{
  const MyApp({super.key});
  @override
  State<MyApp> createState()=>_MyApp();}
class _MyApp extends State<MyApp>{
  final _formkey=GlobalKey<FormState>();
  final _amountcontroller=TextEditingController();
  final _interestcontroller=TextEditingController();
  final _tenurecontroller=TextEditingController();
  String _result="";
  void _calculateEmi(){
    if(_formkey.currentState!.validate()){
      double p=double.tryParse(_amountcontroller.text) ?? 0.0;
      double annualInterest=double.tryParse(_interestcontroller.text) ?? 0.0;
      double r=annualInterest/12/100;
      int n=int.tryParse(_tenurecontroller.text) ?? 0;
      double emi;
      if(r==0){
        emi=p/n;
      }
      else{
        emi=(p*r*(pow(1+r,n)))/(pow(1+r,n)-1);
      }
      double totalInterest=(emi*n)-p;
      setState(() {
        _result="High Temp : ${p.toStringAsFixed(2)}°C\n Daily Avg Temp : ${emi.toStringAsFixed(2)}°C \n Total Temp Drop : ${totalInterest.toStringAsFixed(2)}°C";
}
        );
    }
}
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Weather Calculator",
      home:Scaffold(
        backgroundColor: const Color.fromARGB(255, 243, 242, 225),
        appBar: AppBar(title: Text("Weather Calculator"),backgroundColor: Color.fromARGB(255, 255, 175, 2),),
        body:Container(
          padding: EdgeInsets.all(20),
          child:Form(
            key:_formkey,
            child: Column(
              children: [
                TextFormField(
                  controller: _amountcontroller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText:"High Temperature (°C)",
                    border:OutlineInputBorder()
                  ),
                  validator:(value){
                    if(value==null || value.isEmpty){
                      return "Please enter the high temperature";
                    }
                    if(double.tryParse(value)==null){
                      return "Please enter a valid number";
                    }
                    if(double.tryParse(value)!=null && double.tryParse(value)!<=0){
                      return "Please enter a positive number";
                    }
                    return null;
                  }, ),
                SizedBox(height: 10),
                TextFormField(
                  controller: _interestcontroller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText:"Temperature Drop Rate (%)",
                    border:OutlineInputBorder()
                  ),
                  validator:(value){
                    if(value==null || value.isEmpty){
                      return "Please enter the temperature drop rate";
                    }
                    if(double.tryParse(value)==null){
                      return "Please enter a valid number";
                    }
                    if(double.tryParse(value)!=null && double.tryParse(value)!<=0){
                      return "Please enter a positive number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                SizedBox(height: 10),
                TextFormField(
                  controller: _tenurecontroller,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText:"Forecast Period (Days)",
                    border:OutlineInputBorder()
                  ),
                  validator:(value){
                    if(value==null || value.isEmpty){
                      return "Please enter the forecast period";
                    }
                    if(double.tryParse(value)==null){
                      return "Please enter a valid number";
                    }
                    if(double.tryParse(value)!=null && double.tryParse(value)!<=0){
                      return "Please enter a positive number";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  style:ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 255, 132, 31),
                    foregroundColor: const Color.fromARGB(255, 0, 0, 0)),
                  onPressed: _calculateEmi,
                  child: Text("Calculate Weather")),
                  SizedBox(height: 10),
 Text(_result,style: TextStyle(color:Colors.green,fontSize: 20,fontWeight:FontWeight.bold))
              ],),
            ),
        ),
      )
    );
  }
}
