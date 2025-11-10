import 'package:flutter/material.dart';
void main() {
  runApp(MyApp());}
class Product{
  String name;
  double price;
  String timing;
  Product({required this.name, required this.price, required this.timing});}
class MyApp extends StatelessWidget {
    MyApp({super.key});
  final List<Product> productList=[
    Product(name: "New York", price: 28, timing: "10:00 - 11:00"),
    Product(name: "London", price: 18, timing: "12:00 - 13:00"),
    Product(name: "Tokyo", price: 22, timing: "15:00 - 16:15"),
    Product(name: "Mumbai", price: 32, timing: "17:00 - 18:30"),
    Product(name: "Sydney", price: 25, timing: "19:00 - 20:15")
  ];
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: "Weather Forecast",
      home:Scaffold(
        appBar: AppBar(title:Text('Schedule your forecast check'),backgroundColor:Color.fromARGB(255, 155, 94, 253),centerTitle: true,),
        body:ListView.builder(
          itemCount: productList.length,
          itemBuilder: (context,index){
            final product=productList[index];
            return Column(
              children: [
                SizedBox(height: 10),
                ListTile(
                  leading: CircleAvatar(
                    child:Text(product.name[0]),
                  ),
                  title: Text(product.name),
                  subtitle: Text("${product.price}°C, Timing:${product.timing}"),
                  trailing: TextButton(
                    style:TextButton.styleFrom(
                      backgroundColor: Colors.green,foregroundColor: Colors.white
                    ),
                    onPressed: (){
                      showDialog(
                        context: context,
                        builder: (context)=>AlertDialog(
                          title:Text("Forecast Details"),
                          content: Text("${product.name} Forecast Saved!"),
                          actions:[
                            TextButton(
                              onPressed: ()=>Navigator.pop(context),
                              child: Text("OK"))
                          ],
                        )
                        );
                    },
                    child: Text("View Details")),
                onTap:(){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text("${product.name} is selected"),
                        duration: Duration(seconds: 2),
                    ));},
)
              ],
            );
          },
        )
      )
    );
  }
}
