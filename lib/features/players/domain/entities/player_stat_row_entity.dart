import 'package:equatable/equatable.dart';

class PlayerStatRowEntity extends Equatable {
  const PlayerStatRowEntity({
    required this.categoryId,
    required this.statName,
    required this.value,
  });

  final int categoryId;
  final String statName;
  final String value;

  @override
  List<Object?> get props => [categoryId, statName, value];
}
