import 'package:flutter/material.dart';

class BuilderPage extends StatelessWidget {

  final List<Map<String,String>> buket = [
    {"nama":"Buket Mawar","harga":"Rp50.000"},
    {"nama":"Buket Tulip","harga":"Rp70.000"},
    {"nama":"Buket Lily","harga":"Rp65.000"},
    {"nama":"Buket Matahari","harga":"Rp55.000"},
    {"nama":"Buket Baby Breath","harga":"Rp80.000"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        title: Text("Katalog Buket"),
      ),
      body: ListView.builder(
        itemCount: buket.length,
        itemBuilder: (context,index){
          return Card(
            elevation:5,
            margin: EdgeInsets.symmetric(horizontal:15,vertical:10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.pink,
                child: Icon(Icons.local_florist,color: Colors.white),
              ),
              title: Text(
                buket[index]["nama"]!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                buket[index]["harga"]!,
                style: TextStyle(color: Colors.green),
              ),
              trailing: Icon(Icons.shopping_cart,color: Colors.pink),
            ),
          );
        },
      ),
    );
  }
}