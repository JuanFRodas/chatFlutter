import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/entities/message_entitie.dart';
import 'package:flutter_application_1/presentation/providers/chat_provider.dart';
import 'package:flutter_application_1/presentation/widget/my_message.dart';
import 'package:flutter_application_1/presentation/widget/shared/message_fiel_box.dart'
    show MessageBox;
import 'package:flutter_application_1/presentation/widget/you_message.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        leading: Padding(
          padding: EdgeInsets.all(1.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'data:image/jpeg;base64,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',
            ),
          ),
        ),
        title: Text('Chat del amor'),
        centerTitle: true,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final chatProvider = context.watch<ChatProvider>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  return (message.fromWho == FromWho.hers)
                      ? HerMessageBubble(messageHer: message)
                      : MyMessageBubble(messageText: message);
                },
              ),
            ),
            MessageBox(onValue: (value) => chatProvider.sendMessage(value)),
          ],
        ),
      ),
    );
  }
}
