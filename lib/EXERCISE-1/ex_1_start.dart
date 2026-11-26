import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
              // TODO
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [for (var i = 0; i < 3; i++) Text(colors[i])],
              ),

              Label("Method 2: Map", bold: true),
              // TODO
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [...colors.map((item) => Text(item))],
              ),

              Label("Method 23: Dedicated Function", bold: true),
              // TODO
              Map(),
            ],
          ),
        ),
      ),
    ),
  );
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}

class Map extends StatelessWidget {
  const Map({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [...colors.map((item) => Text(item))],
      ),
    );
  }
}
