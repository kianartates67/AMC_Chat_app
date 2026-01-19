import 'package:flutter/material.dart';
import 'screens/chat_screen.dart';
import 'package:flutter_gemini/flutter_gemini.dart';

// 1. Dagdagan ng 'async' dito
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Gemini.init(apiKey: 'AIzaSyBFecCOALd0A3gApTU_KN2KIYVgpDoamr0');
  runApp(ChatApp());
}

class ChatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat UI Lab - Complete ✅',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: ChatScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}