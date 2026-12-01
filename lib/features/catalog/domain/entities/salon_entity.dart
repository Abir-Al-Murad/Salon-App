import 'package:equatable/equatable.dart';

class SalonEntity extends Equatable {
  const SalonEntity({
    required this.id,
    required this.name,
    required this.openingTime,
    required this.closingTime,
    required this.closedWeekdays,
    required this.advanceDays,
    required this.dailyCapacity,
  });

  final String id;
  final String name;
  final String? openingTime;
  final String? closingTime;
  final List<int> closedWeekdays;
  final int? advanceDays;
  final int? dailyCapacity;

  @override
  List<Object?> get props => [
    id,
    name,
    openingTime,
    closingTime,
    closedWeekdays,
    advanceDays,
    dailyCapacity,
  ];
}
