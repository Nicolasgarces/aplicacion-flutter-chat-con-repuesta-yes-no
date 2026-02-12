import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {
  final ValueChanged<String> onValue;

  const MessageFieldBox({super.key, required this.onValue});

  @override
  Widget build(BuildContext context) {
    // Controlador para manejar el texto ingresado en la caja
    final textController = TextEditingController();

    // Nodo de enfoque para controlar el foco del campo de texto
    final focusNode = FocusNode();

    // Define el borde que tendrá la caja de texto (sin borde visible, pero con esquinas redondeadas)
    final outLineInputBorder = UnderlineInputBorder(
      borderSide: const BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(20),
    );

    // Configura el estilo y funcionalidad visual del TextFormField
    final inputDecoration = InputDecoration(
      hintText:
          'End your message with a "?"', // texto que aparece como sugerencia
      enabledBorder: outLineInputBorder, // borde cuando no está enfocado
      focusedBorder: outLineInputBorder, // borde cuando está enfocado
      filled: true, // activa el color de fondo por defecto
      suffixIcon: IconButton(
        icon: const Icon(Icons.send_outlined), // ícono al final del campo
        onPressed: () {
          // Obtiene el texto ingresado en el campo
          final textValue = textController.value.text;
          onValue(textValue);
          // Limpia el campo de texto después de enviar
          textController.clear();
        },
      ),
    );
    // Retorna el campo de texto con toda la configuración aplicada
    return TextFormField(
      // Al hacer tap fuera de la caja, pierde el foco (cierra el teclado)
      onTapOutside: (_) => focusNode.unfocus(),
      // Asocia el focusNode para poder controlar el foco manualmente
      focusNode: focusNode,
      // Asocia el controlador para poder acceder al texto ingresado
      controller: textController,
      // Aplica la decoración configurada anteriormente
      decoration: inputDecoration,
      // Se ejecuta al presionar "enter" en el teclado
      onFieldSubmitted: (value) {
        // Limpia el campo de texto luego de enviar
        textController.clear();
        // Vuelve a enfocar el campo para que el teclado no se cierre
        focusNode.requestFocus();
        onValue(value);
      },
    );
  }
}
