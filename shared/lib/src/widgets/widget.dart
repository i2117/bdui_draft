import 'package:shared/shared.dart';

/// Базовый класс для всех виджетов, отрисовывающихся на сервере
abstract class SWidget {
  Widget toProto();

  // Вспомогательные методы для удобства
  // Map<String, dynamic> toJson() => toProto().toJson();
  // List<int> toBytes() => toProto().writeToBuffer();
}