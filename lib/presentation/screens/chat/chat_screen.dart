import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/presentation/providers/chat_provider.dart';
import 'package:yes_no_app/presentation/widgets/chat/her_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/chat/my_message_bubble.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

// si el nombre de la clase contiene screen es porque retorna un scafold
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/236x/49/6c/9d/496c9d566862735ef8b75caeb8042703.jpg',
            ),
          ),
        ),
        title: Text('My love'),
        centerTitle: false,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
//aqui estamos pidiendo la informacion al arbol de widgets watch(hace que un widget se reconstruya cada vez que los datos cambian)
    final chatProvider = context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                //llama a la instancia de scrollControler que enlaza este controlador con el chatprovider
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  return (message.fromWho == FromWho.hers
                      ? HerMessageBubble(message: message)
                      : MyMessageBubble( message: message));
                },
              ),
            ),
           MessageFieldBox(
            onValue: (value) => chatProvider.sendMessage(value),
           ),
          ],
        ),
      ),
    );
  }
}
