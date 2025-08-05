import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "idCard",
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Digital Id Card', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          margin: EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),

          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 15, horizontal: 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage('avatar/girlAvatar.jpg'),
                ),

                //SizedBox(height: 10),
                ListTile(
                  title: Text(
                    "Baishakhi Deb Momo",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),

                  subtitle: Text(
                    "Batch: 61st, Department of CSE",
                    style: TextStyle(fontSize: 20),
                    textAlign: TextAlign.center,
                  ),
                ),

                Divider(height: 10, thickness: 2),

                ListTile(
                  leading: Icon(Icons.badge),
                  title: Text('ID:0182310012101163'),
                ),

                ListTile(
                  leading: Icon(Icons.email),
                  title: Text('IEmail: bdm@gmail.com'),
                ),

                ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('Phone: 01234567891'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
