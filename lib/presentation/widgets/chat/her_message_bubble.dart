import 'package:flutter/material.dart';
import 'package:yes_no_app/domain/entities/message.dart';

/// Widget que representa un "globo" de mensaje recibido (por ejemplo, de otra persona)
class HerMessageBubble extends StatelessWidget {
  final Message message;

  const HerMessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    // Obtiene el esquema de colores actual del tema usando el context (usado para estilizar el mensaje)
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start, // Alinea todo a la izquierda
      children: [
        // Contenedor que simula el mensaje de texto recibido
        Container(
          decoration: BoxDecoration(
            color:
                colors.secondary, // Color de fondo del globo (usando el tema)
            borderRadius: BorderRadius.circular(20), // Bordes redondeados
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              message.text,
              style: const TextStyle(
                color: Colors.white,
              ), // Texto blanco sobre fondo oscuro
            ),
          ),
        ),

        const SizedBox(height: 5), // Espacio entre el texto y la imagen
        // Imagen asociada al mensaje (puede ser un GIF o imagen animada)
        _ImageBubble(message.imageUrl!),

        SizedBox(height: 10), // Espacio inferior final del mensaje
      ],
    );
  }
}

/// Widget privado que representa una burbuja de imagen (por ejemplo, un GIF)
class _ImageBubble extends StatelessWidget {
  final String imageUrl;

  const _ImageBubble(this.imageUrl);

  @override
  Widget build(BuildContext context) {
    // Obtiene el tamaño de la pantalla por medio del context (usado para ajustar el ancho de la imagen)
    final size = MediaQuery.of(context).size;

    return ClipRRect(
      borderRadius: BorderRadius.circular(
        20,
      ), // Bordes redondeados en la imagen
      child: Image.network(
        // URL de la imagen (en este caso, un GIF desde yesno.wtf)
        imageUrl,
        // La imagen ocupa el 70% del ancho de la pantalla
        width: size.width * 0.7,
        height: 150, // Altura fija
        fit:
            BoxFit
                .cover, // La imagen se ajusta sin deformarse, recortando si es necesario
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: size.width * 0.7,
            height: 150,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: const Text('Mi amor esta enviando una imagen'),
          );
        },
      ),
    );
  }
}
