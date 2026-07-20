import 'package:flutter/material.dart';

class GridviewP extends StatefulWidget {
  const GridviewP({super.key});

  @override
  State<GridviewP> createState() => _GridviewPState();
}

class _GridviewPState extends State<GridviewP> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Gridview",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 300,
            crossAxisSpacing: 10, 
            mainAxisSpacing: 10,
          ),
          children: [
            Image.asset("assets/images/image1.png"),
            Image.asset("assets/images/image2.png"),
            Image.asset("assets/images/image3.png"),
            Image.asset("assets/images/image4.png"),
            Image.asset("assets/images/image5.png"),
            Image.asset("assets/images/image6.png"),
            Image.asset("assets/images/image1.png"),
            Image.asset("assets/images/image2.png"),
            Image.asset("assets/images/image3.png"),
            Image.asset("assets/images/image4.png"),
            Image.asset("assets/images/image5.png"),
            Image.asset("assets/images/image6.png"),
            Image.asset("assets/images/image1.png"),
            Image.asset("assets/images/image2.png"),
            Image.asset("assets/images/image3.png"),
            Image.asset("assets/images/image4.png"),
            Image.asset("assets/images/image5.png"),
            Image.asset("assets/images/image6.png"),
          ], 
        ),
      ),
    );
  }
}
