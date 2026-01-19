import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import '../models/chat_message.dart';
import '../widgets/message_bubble.dart';
import '../widgets/input_bar.dart';

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = [];

  void addMessage(String text, bool isUser) {
    setState(() {
      messages.insert(0, ChatMessage(
        text: text,
        isUsermessage: isUser, // Siguraduhin na 'isUserMessage' ito sa model mo
        timestamp: DateTime.now(),
      ));
    });
  }

  // Inayos ang parameter name mula 'Text' -> 'text'
  Future<void> handleSend(String text) async {
    addMessage(text, true);

    try {
      // Ang Gemini response ay kailangang i-access via .output
      final response = await Gemini.instance.text(text);

      // Ang flutter_gemini package ay nagbabalik ng output sa 'content' o 'output'
      // Depende sa version, karaniwan ay: response?.output
      String? botResponse = response?.output;

      if (botResponse != null && botResponse.isNotEmpty) {
        addMessage(botResponse, false);
      } else {
        addMessage('Sorry, I did not understand.', false);
      }
    } catch (e) {
      print("Gemini Error: $e");
      addMessage('Error: Cannot connect to AI.', false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat UI ✅'),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.isEmpty
                ? const Center(child: Text('Send message to start!'))
                : ListView.builder(
              reverse: true,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return MessageBubble(
                  message: messages[index],
                );
              },
            ),
          ),
          InputBar(onSendMessage: handleSend),
        ],
      ),
    );
  }
}