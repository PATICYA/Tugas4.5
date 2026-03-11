import 'package:flutter/material.dart';
import 'builder_page.dart';
import 'separated_page.dart';
import 'custom_page.dart';
import 'default_page.dart';

void main() {
  runApp(BuketApp());
}

class BuketApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Florista App",
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  Widget menuItem(BuildContext context, IconData icon, String title, Widget page, Color color){
    return Card(
      elevation: 6,
      margin: EdgeInsets.symmetric(vertical:10, horizontal:15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Icon(icon,color: Colors.white),
        ),
        title: Text(
          title,
          style: TextStyle(fontSize:18,fontWeight: FontWeight.bold),
        ),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder:(context)=>page),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: Text("Florista App 🌸"),
        centerTitle: true,
      ),
      body: ListView(
        children: [

          SizedBox(height:15),

          menuItem(context, Icons.local_florist,
              "Katalog Buket",
              BuilderPage(),
              Colors.pink),

          menuItem(context, Icons.star,
              "Buket Premium",
              SeparatedPage(),
              Colors.orange),

          menuItem(context, Icons.discount,
              "Promo Buket",
              CustomPage(),
              Colors.red),

          menuItem(context, Icons.settings,
              "Pengaturan",
              DefaultPage(),
              Colors.blue),

        ],
      ),
    );
  }
}