import 'package:dio/dio.dart';
import 'package:yes_no_app/domain/entities/message.dart';
import 'package:yes_no_app/infrastructure/models/yes_no_model.dart';

class GetYesNoAnswer {
  final _dio = Dio();

  Future<Message> getAnswer() async {
// se hace la petición con dio
    final response = await _dio.get('https://yesno.wtf/api');
//pasamos al factory la respuesta de la peticion y ya tenemos armado el map
    final yesNoModel = YesNoModel.fromJsonMap(response.data);
//retornamos la instancia del mensaje
    return yesNoModel.toMessageEntity();
  }
}
