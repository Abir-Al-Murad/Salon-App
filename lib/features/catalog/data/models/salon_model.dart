import '../../domain/entities/salon_entity.dart';

class SalonModel extends SalonEntity {
  const SalonModel({
    required super.id,
    required super.name,
    super.openingTime,
    super.closingTime,
    super.closedWeekdays = const [],
    super.advanceDays,
    super.dailyCapacity,
  });

  factory SalonModel.fromJson(Map<String, dynamic> json) => SalonModel(
    id: json['id'] as String,
    name: json['name'] as String,
    openingTime: json['openingTime'] as String?,
    closingTime: json['closingTime'] as String?,
    closedWeekdays: (json['closedWeekdays'] as List? ?? const [])
        .map((day) => (day as num).toInt())
        .toList(),
    advanceDays: (json['advanceDays'] as num?)?.toInt(),
    dailyCapacity: (json['dailyCapacity'] as num?)?.toInt(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'openingTime': openingTime,
    'closingTime': closingTime,
    'closedWeekdays': closedWeekdays,
    'advanceDays': advanceDays,
    'dailyCapacity': dailyCapacity,
  };
}
