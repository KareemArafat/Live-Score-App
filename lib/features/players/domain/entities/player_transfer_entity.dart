import 'package:equatable/equatable.dart';

class PlayerTransferEntity extends Equatable {
  const PlayerTransferEntity({
    required this.title,
    required this.date,
    required this.clubId,
    required this.clubName,
    required this.clubImage,
  });

  final String title;
  final DateTime? date;
  final int clubId;
  final String clubName;
  final String clubImage;

  @override
  List<Object?> get props => [title, date, clubId, clubName, clubImage];
}
