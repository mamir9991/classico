

import 'package:classico/chat_app_9/pages/chat_page.dart';
import 'package:classico/chat_app_9/pages/login_page.dart';
import 'package:classico/chat_app_9/pages/resgister_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChatApp extends StatelessWidget {
  const ChatApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        LoginPage.id: (context) => LoginPage(),
        RegisterPage.id: (context) => RegisterPage(),
        ChatPage.id : (context) => ChatPage()
      },
      initialRoute: LoginPage.id,
    );
  }
}