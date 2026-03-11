import 'package:flutter/material.dart';

class DefaultPage extends StatefulWidget {
  @override
  _DefaultPageState createState() => _DefaultPageState();
}

class _DefaultPageState extends State<DefaultPage> {

  bool notifikasi = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        title: Text("Pengaturan"),
      ),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [

          Card(
            child: ListTile(
              leading: Icon(Icons.notifications,color: Colors.blue),
              title: Text("Notifikasi Promo"),
              trailing: Switch(
                value: notifikasi,
                onChanged: (value){
                  setState(() {
                    notifikasi=value;
                  });
                },
              ),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.phone,color: Colors.green),
              title: Text("Kontak Toko"),
            ),
          ),

          Card(
            child: ListTile(
              leading: Icon(Icons.location_on,color: Colors.red),
              title: Text("Lokasi Toko"),
            ),
          ),

        ],
      ),
    );
  }
}