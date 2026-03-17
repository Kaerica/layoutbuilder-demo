import 'package:flutter/material.dart';

void main() {
  runApp(LayoutBuilderDemo());
}

class LayoutBuilderDemo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ResponsiveBoxes(),
    );
  }
}

class ResponsiveBoxes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LayoutBuilder Responsive Demo"),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {

          double boxWidth;

          if (constraints.maxWidth < 600) {
            boxWidth = constraints.maxWidth / 1.5;
          } else if (constraints.maxWidth < 900) {
            boxWidth = constraints.maxWidth / 3;
          } else {
            boxWidth = constraints.maxWidth / 5;
          }

          return Center(
            child: Wrap(
              spacing: 20,
              runSpacing: 20,
              children: [
                buildBox(boxWidth, Colors.red),
                buildBox(boxWidth, Colors.blue),
                buildBox(boxWidth, Colors.green),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildBox(double width, Color color) {
    return Container(
      width: width,
      height: 120,
      color: color,
      child: Center(
        child: Text(
          "Responsive Box",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}