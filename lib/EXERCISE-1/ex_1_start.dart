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
              Text("Start"),
              for (var i = 0; i< 10; i++) Text('Item $i'), 
              Text("End"),

              Label("Method 2: Map", bold: true),
              Text("Start"),
              ...colors.map((text) => Text(text)),
              Text("End"),

              Label("Method 3: Dedicated Function", bold: true),
              Text("Start"),
              ...getColors(),
              Text("End"),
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
// List<Widget> getColors() => colors.map((item) => Text(item)).toList();
List<Widget> getColors(){

 return colors.map((item) => Text(item)).toList();
}