import '../../domain/entities/cutter_entity.dart';

class CutterModel extends CutterEntity {
  const CutterModel({
    required super.id,
    required super.name,
    required super.available,
  });

  factory CutterModel.fromJson(Map<String, dynamic> json) => CutterModel(
    id: json['id'] as String,
    name: json['name'] as String,
    available: json['available'] as bool? ?? false,
  );
}
