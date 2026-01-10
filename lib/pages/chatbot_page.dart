import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../services/chatbot_api.dart';

class ChatbotPage extends StatefulWidget {
  const ChatbotPage({super.key});

  @override
  State<ChatbotPage> createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final TextEditingController controller = TextEditingController();
  final List<String> messages = [];

  late ChatbotApi api;

  @override
  void initState() {
    super.initState();
    api = ChatbotApi(Dio());
  }

  Future<void> sendMessage() async {
    final question = controller.text;
    if (question.isEmpty) return;

    setState(() {
      messages.add(" $question");
    });

    controller.clear();

    try {
      final response = await api.sendMessage({
        "question": question,
      });

      setState(() {
        messages.add(" ${response.response}");
      });
    } catch (e) {
      setState(() {
        messages.add(" Erreur lors de la réponse");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chatbot"),
      ),
      body: Column(
        children: [
          // Messages area
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    messages[index],
                    style: theme.textTheme.bodyMedium,
                  ),
                );
              },
            ),
          ),

          // Input area
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Posez votre question...",
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
