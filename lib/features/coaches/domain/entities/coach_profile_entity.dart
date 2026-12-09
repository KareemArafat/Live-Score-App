import 'package:equatable/equatable.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_transfer_entity.dart';

class CoachProfileEntity extends Equatable {
  const CoachProfileEntity({
    required this.coachId,
    required this.coachName,
    required this.coachImage,
    required this.age,
    required this.birthdate,
    required this.countryName,
    required this.countryCode,
    this.countryId = 0,
    required this.contractUntil,
    required this.height,
    required this.trophiesCount,
    required this.clubId,
    required this.clubName,
    required this.clubImage,
    required this.appointedAt,
    this.transfers = const <CoachTransferEntity>[],
  });

  final int coachId;
  final String coachName;
  final String coachImage;
  final int? age;
  final String birthdate;
  final String countryName;
  final String countryCode;
  final int countryId;
  final String contractUntil;
  final String height;
  final int trophiesCount;
  final int clubId;
  final String clubName;
  final String clubImage;
  final DateTime? appointedAt;
  final List<CoachTransferEntity> transfers;

  @override
  List<Object?> get props => [
    coachId,
    coachName,
    coachImage,
    age,
    birthdate,
    countryName,
    countryCode,
    countryId,
    contractUntil,
    height,
    trophiesCount,
    clubId,
    clubName,
    clubImage,
    appointedAt,
    transfers,
  ];
}
