import 'package:flutter/material.dart';
import 'package:whatsapp/home_screen.dart';

void main (){
  runApp(WhatsAppApplication ());
}


class WhatsAppApplication extends StatelessWidget{
  const WhatsAppApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        brightness: Brightness.dark
      ),
      home: HomeScreen(),
    );
  }

}

