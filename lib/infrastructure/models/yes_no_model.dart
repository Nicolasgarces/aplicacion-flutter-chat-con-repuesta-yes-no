// To parse this JSON data, do
//
//     final yesNoModel = yesNoModelFromJson(jsonString);

import 'package:yes_no_app/domain/entities/message.dart';

class YesNoModel {
  final String answer;
  final bool forced;
  final String image;

  YesNoModel({required this.answer, required this.forced, required this.image});
//factory para armar el map con la respuesta de la peticion
  factory YesNoModel.fromJsonMap(Map<String, dynamic> json) => YesNoModel(
    answer: json["answer"],
    forced: json["forced"],
    image: json["image"],
  );
//map opcional
  Map<String, dynamic> toJson() => {
    "answer": answer,
    "forced": forced,
    "image": image,
  };
//instancia de message con los valores de la api
  Message toMessageEntity() => Message(
    text: answer == 'yes' ? 'si' : 'no',
    fromWho: FromWho.hers,
    imageUrl: image);
}
