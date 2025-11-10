import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Weather Forecast",
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 210, 226, 255),
        appBar: AppBar(
          title: Text("Weather Forecast"),
          backgroundColor: Colors.blue,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                "Cities Available",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.green),   ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Column(
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/512/387/387561.png",
                    width: 100,
                    height: 100,  ),
                  SizedBox(height: 8),
                  Text("New York", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text("Check Weather"),
                  ), ], ),
              SizedBox(width: 100),
              Column(
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/512/387/387561.png",
                    width: 100,
                    height: 100,  ),
                  SizedBox(height: 8),
                  Text("London", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text("Check Weather"),
                  ),      ],    ),
              SizedBox(width: 100),
              Column(
                children: [
                  Image.network(
                    "https://cdn-icons-png.flaticon.com/512/387/387561.png",
                    width: 100,
                    height: 100,  ),
                  SizedBox(height: 8),
                  Text("Tokyo", style: TextStyle(fontSize: 18)),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {},
                    child: Text("Check Weather"),
                  ),  ],
              ),  ]  ),
              Divider(thickness: 2, height: 40),
              Text(
                "Weather Conditions Available",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),  ),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [Column(children: [
                      Image.network(
                    "https://cdn-icons-png.flaticon.com/512/387/387530.png",
                    width: 200,
                    height: 200,  ),
                  Text("Sunny",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,color: Colors.red),)
                    ],   ),
                  Column(
                    children: [  Image.network("https://cdn-icons-png.flaticon.com/512/2913/2913133.png",
                    width: 200,  height: 200,  ),
                  Text("Rainy",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,color: Colors.red),)  ],    ),
                  Column(
                    children: [
                      Image.network(
                    "https://cdn-icons-png.flaticon.com/512/2913/2913145.png",
                    width: 200,
                    height: 200,  ),
                  Text("Cloudy",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold,color: Colors.red),) ], ),
  ],),],
),),) ,);
}}
