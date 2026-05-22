


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CardPage extends StatelessWidget{
  const CardPage({super.key});

  static String id = "CardPage";

  @override
  Widget build(BuildContext context) {
    String data = ModalRoute.of(context)?.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Card Page'),
      ),
      body: Center(
        child: Text("Card Page\n $data",textAlign: TextAlign.center,)
      )
    );
  }

}