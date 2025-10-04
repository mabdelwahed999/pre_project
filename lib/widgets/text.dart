import 'package:flutter/material.dart';

class MyText extends StatelessWidget {
  const MyText({super.key, required this.textcategory});
final String textcategory;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Text('$textcategory News',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
    );
  }
}
