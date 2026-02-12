import 'package:flutter/material.dart';
import 'package:yes_no_app/config/helpers/get_yes_no_answer.dart';
import 'package:yes_no_app/domain/entities/message.dart';

class ChatProvider extends ChangeNotifier {
  // se crea una instancia de ScrollController que enlaza el Chatprovider con controller de esa pantalla para crear el scroll
  final ScrollController chatScrollController = ScrollController();
  final GetYesNoAnswer getYesNoAnswer = GetYesNoAnswer();

  List<Message> messageList = [
    Message(text: "Hola mi amor", fromWho: FromWho.me),
    Message(text: "Ya regresaste del trabajo?", fromWho: FromWho.me),
  ];

  //esta funcion será llamada cada que se escriba un mensaje
  Future<void> sendMessage(String text) async {
    if (text.isEmpty) return;
    //se crea una instancia de message
    final newMessage = Message(text: text, fromWho: FromWho.me);
    //se añade ese mensaje a la lista de mensajes
    messageList.add(newMessage);
    //si el mensaje que yo envio finaliza con '?' se ejecuta la funcion
    if (text.endsWith('?')) herReply();

    //se llama esta funcion para noticificar a flutter q algo en el chatprovider cambio y flutter se tiene que volver a dibujar
    notifyListeners();
    moveScrollToBottom();
  }

  Future<void> herReply() async {
    final herMessage = await getYesNoAnswer.getAnswer();
    messageList.add(herMessage);
    notifyListeners();
    moveScrollToBottom();
  }

  Future moveScrollToBottom() async {
    await Future.delayed(Duration(milliseconds: 100));

    chatScrollController.animateTo(
      chatScrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
