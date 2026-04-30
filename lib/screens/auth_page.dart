import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Love Net Chat',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: HomePage(),
    );
  }
}

class Girl {
  final String name;
  final int age;
  final String image;
  final String phone;

  Girl({
    required this.name,
    required this.age,
    required this.image,
    required this.phone,
  });
}

List<Girl> girls = [
  Girl(name: "Amira", age: 24, image: "assets/g1.jpg", phone: "255712345678"),
  Girl(name: "Sarah", age: 22, image: "assets/g2.jpg", phone: "255712345678"),
  Girl(name: "Lily", age: 23, image: "assets/g3.jpg", phone: "255712345678"),
  Girl(name: "Rose", age: 25, image: "assets/g4.jpg", phone: "255712345678"),
];

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Love Net Chat"), centerTitle: true),
      body: GridView.builder(
        padding: EdgeInsets.all(10),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
        ),
        itemCount: girls.length,
        itemBuilder: (context, index) {
          final girl = girls[index];
          return Card(
            child: Column(
              children: [
                Expanded(child: Image.asset(girl.image, fit: BoxFit.cover)),
                Text(
                  "${girl.name}, ${girl.age}",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailPage(girl: girl)),
                    );
                  },
                  child: Text("View"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final Girl girl;

  DetailPage({required this.girl});

  void openWhatsApp(String phone) async {
    final url = "https://wa.me/$phone";
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(girl.name)),
      body: Column(
        children: [
          Image.asset(girl.image, height: 300, fit: BoxFit.cover),
          SizedBox(height: 10),
          Text(
            "${girl.name}, ${girl.age}",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),

          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: () => openWhatsApp(girl.phone),
            child: Text("Chat on WhatsApp"),
          ),

          SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PaymentPage()),
              );
            },
            child: Text("Make Payment"),
          ),
        ],
      ),
    );
  }
}

class PaymentPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Payment Info")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              leading: Icon(Icons.payment, color: Colors.green),
              title: Text("LIPA Number"),
              subtitle: Text("1234567"),
            ),
            ListTile(
              leading: Icon(Icons.phone_android, color: Colors.green),
              title: Text("M-Pesa"),
              subtitle: Text("0712345678"),
            ),
            ListTile(
              leading: Icon(Icons.account_balance, color: Colors.blue),
              title: Text("Tigo Pesa"),
              subtitle: Text("0652345678"),
            ),
            ListTile(
              leading: Icon(Icons.account_balance_wallet),
              title: Text("Bank"),
              subtitle: Text("CRDB Bank\nAcc: 0123456789"),
            ),
          ],
        ),
      ),
    );
  }
}
