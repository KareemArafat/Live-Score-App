import 'package:equatable/equatable.dart';

class CoachTransferEntity extends Equatable {
  const CoachTransferEntity({
    required this.title,
    required this.date,
    required this.clubId,
    required this.clubName,
    required this.clubImage,
    required this.active,
  });

  final String title;
  final DateTime? date;
  final int clubId;
  final String clubName;
  final String clubImage;
  final bool active;

  @override
  List<Object?> get props => [title, date, clubId, clubName, clubImage, active];
}
