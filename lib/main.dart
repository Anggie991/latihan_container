import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Latihan Container',
      home: MyHome(),
    );
  }
}
class MyHome extends StatelessWidget {
  const MyHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan Container'),
        backgroundColor: Colors.red,
        actions: const[
          Icon(Icons.search),
          SizedBox(width: 20),
          Icon(Icons.person),
          SizedBox(width: 10),
        ],
      ),
      body: Center(
        child: Countainer(
          width: 150,
          height: 150,
          Alignment: Alignment.center,
          margin: const EdgeInsets.only(top:20, left:20),
          Padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.red, Colors.black],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
        ),
            borderRadius: BorderRadius.circular(20),
            boder: Border.all(
              color: Colors.white,
              width: 4,
            ),

            image: const DecorationImage(
              image: NetworkImage('assets/images/download.png'),
              fit: BoxFit.cover,
            ),
          ),
            transform: Matrix4.rotationZ(0.1),
            child: const Text(
            "Ini adalah widget Container",
              style: TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              backgroundColor: Colors.black54,
            ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    ),
  }
}