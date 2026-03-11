import 'package:flutter/material.dart';

class CustomPage extends StatelessWidget {

  final List<String> promo = [
    "Diskon Buket Mawar 20%",
    "Promo Valentine",
    "Promo Wisuda",
    "Promo Anniversary"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      appBar: AppBar(
        title: Text("Promo Buket"),
        backgroundColor: Colors.red,
      ),
      body: ListView.custom(
        padding: EdgeInsets.all(15),
        childrenDelegate: SliverChildBuilderDelegate(
              (context,index){
            return Card(
              color: Colors.red[100],
              child: ListTile(
                leading: Icon(Icons.local_offer,color: Colors.red),
                title: Text(
                  promo[index],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            );
          },
          childCount: promo.length,
        ),
      ),
    );
  }
}