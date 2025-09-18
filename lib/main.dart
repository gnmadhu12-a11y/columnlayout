import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'column layout example',
      home: const ColumnLayout(),
    );
  }
}

class ColumnLayout extends StatefulWidget {
  const ColumnLayout({super.key});

  @override
  State<ColumnLayout> createState() => _ColumnLayoutState();
}

class _ColumnLayoutState extends State<ColumnLayout> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment
          .center, // as we know main axis is vertical for column
      crossAxisAlignment:
          CrossAxisAlignment.start, // cross axis is horizontal for column
      children: <Widget>[            // baseline is for text and we are not having any text in container
                                      // so it is throwing an error
        Container(
            height: 50,
            width: 50,
            color: Colors.orange), // let us see in the implementation
        Container(
            height: 50,
            width: 50,
            color: Colors
                .green), // how mainAxisAlignment and crossAxisAlignment works
        Container(height: 50, width: 50, color: Colors.yellow),
      ],
    );
  }
}
