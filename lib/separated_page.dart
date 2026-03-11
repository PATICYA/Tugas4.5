import 'package:flutter/material.dart';

class SeparatedPage extends StatelessWidget {

  final List<String> premium = [
    "Buket Mawar Premium",
    "Buket Tulip Premium",
    "Buket Lily Premium",
    "Buket Rose Gold"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: Text("Buket Premium"),
        backgroundColor: Colors.orange,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(15),
        itemCount: premium.length,
        itemBuilder: (context,index){
          return Card(
            elevation:4,
            child: ListTile(
              leading: Icon(Icons.star,color: Colors.amber,size:30),
              title: Text(
                premium[index],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          );
        },
        separatorBuilder: (context,index){
          return SizedBox(height:10);
        },
      ),
    );
  }
}