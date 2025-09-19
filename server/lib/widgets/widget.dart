import 'package:shared/shared.dart' as shared;

abstract class Widget {
  shared.Widget toProto(); // Метод для преобразования в protobuf

  // Вспомогательные методы для удобства
  // Map<String, dynamic> toJson() => toProto().toJson();
  // List<int> toBytes() => toProto().writeToBuffer();
}