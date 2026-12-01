import 'package:equatable/equatable.dart';

class CutterEntity extends Equatable {
  const CutterEntity({
    required this.id,
    required this.name,
    required this.available,
  });

  final String id;
  final String name;
  final bool available;

  @override
  List<Object?> get props => [id, name, available];
}
