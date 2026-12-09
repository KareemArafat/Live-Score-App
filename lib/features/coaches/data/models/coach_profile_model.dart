import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_profile_entity.dart';
import 'package:live_score_app/features/coaches/domain/entities/coach_transfer_entity.dart';

class CoachProfileModel {
  static const List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  CoachProfileModel({
    required this.id,
    required this.name,
    required this.age,
    required this.birthdate,
    required this.countryName,
    required this.countryCode,
    required this.countryId,
    required this.contractUntil,
    required this.height,
    required this.trophiesCount,
    required this.clubId,
    required this.clubName,
    required this.appointedAt,
    required this.transfers,
  });

  final int? id;
  final String name;
  final int? age;
  final String birthdate;
  final String countryName;
  final String countryCode;
  final int countryId;
  final String contractUntil;
  final String height;
  final int trophiesCount;
  final int? clubId;
  final String clubName;
  final DateTime? appointedAt;
  final List<CoachTransferEntity> transfers;

  factory CoachProfileModel.fromJson(Map<String, dynamic> json) {
    final List athletes = json["athletes"] as List? ?? [];
    final Map<String, dynamic> athlete = athletes.isEmpty
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(athletes.first as Map);
    final List competitors = json["competitors"] as List? ?? [];
    final List countries = json["countries"] as List? ?? [];

    final int? clubId = (athlete["clubId"] as num?)?.toInt();
    String clubName = '';
    for (final item in competitors) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
      if (map["id"] == clubId) clubName = map["name"]?.toString() ?? '';
    }

    final int? nationalityId = (athlete["nationalityId"] as num?)?.toInt();
    String countryCode = '';
    String countryName = athlete["nationalityName"]?.toString() ?? '';
    for (final item in countries) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
      if (map["id"] == nationalityId) {
        countryCode = map["code"]?.toString() ?? '';
        if (countryName.isEmpty) countryName = map["name"]?.toString() ?? '';
      }
    }

    String birthdate = '';
    String height = '';
    int trophiesCount = 0;
    final List details = athlete["playerDetails"] as List? ?? [];
    for (final item in details) {
      final Map<String, dynamic> detail = Map<String, dynamic>.from(
        item as Map,
      );
      final String title = detail["title"]?.toString() ?? '';
      final String value = detail["value"]?.toString() ?? '';
      final String lower = title.toLowerCase();
      if (lower == 'height') height = value;
      if (lower.contains('troph')) {
        trophiesCount = int.tryParse(value) ?? 0;
      }
      if (RegExp(r'^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$').hasMatch(title)) {
        birthdate = _longDate(
          DateTime.tryParse(
            "${title.substring(6)}-${title.substring(3, 5)}-${title.substring(0, 2)}",
          ),
        );
      }
    }

    DateTime? appointedAt;
    for (final item in athlete["transfers"] as List? ?? []) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
      if (map["active"] == true) {
        appointedAt = DateTime.tryParse(map["date"]?.toString() ?? '');
      }
    }

    final List<CoachTransferEntity> transfers = [];
    for (final item in athlete["transfers"] as List? ?? []) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
      final int transferClubId = (map["competitorId"] as num?)?.toInt() ?? 0;
      String transferClubName = '';
      for (final competitor in competitors) {
        final Map<String, dynamic> competitorMap = Map<String, dynamic>.from(
          competitor as Map,
        );
        if (competitorMap["id"] == transferClubId) {
          transferClubName = competitorMap["name"]?.toString() ?? '';
        }
      }
      transfers.add(
        CoachTransferEntity(
          title: map["transferTitle"]?.toString() ?? '',
          date: DateTime.tryParse(map["date"]?.toString() ?? ''),
          clubId: transferClubId,
          clubName: transferClubName,
          clubImage: ApiConst.teamImage(transferClubId),
          active: map["active"] == true,
        ),
      );
    }
    transfers.sort(
      (a, b) => (b.date ?? DateTime(0)).compareTo(a.date ?? DateTime(0)),
    );

    return CoachProfileModel(
      id: (athlete["id"] as num?)?.toInt(),
      name: athlete["name"]?.toString() ?? '',
      age: (athlete["age"] as num?)?.toInt(),
      birthdate: birthdate,
      countryName: countryName,
      countryCode: countryCode,
      countryId: nationalityId ?? 0,
      contractUntil: _date(
        DateTime.tryParse(athlete["contractUntil"]?.toString() ?? ''),
      ),
      height: height,
      trophiesCount: trophiesCount,
      clubId: clubId,
      clubName: clubName,
      appointedAt: appointedAt,
      transfers: transfers,
    );
  }

  static String _longDate(DateTime? date) {
    if (date == null) return '';
    return "${months[date.month - 1]} ${date.day}, ${date.year}";
  }

  static String _date(DateTime? date) {
    if (date == null) return '';
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    final String year = (date.year % 100).toString().padLeft(2, '0');
    return "$day/$month/$year";
  }

  CoachProfileEntity toEntity() {
    final int coach = id ?? 0;
    final int club = clubId ?? 0;
    return CoachProfileEntity(
      coachId: coach,
      coachName: name,
      coachImage: ApiConst.playerTeamImage(coach),
      age: age,
      birthdate: birthdate,
      countryName: countryName,
      countryCode: countryCode,
      countryId: countryId,
      contractUntil: contractUntil,
      height: height,
      trophiesCount: trophiesCount,
      clubId: club,
      clubName: clubName,
      clubImage: ApiConst.teamImage(club),
      appointedAt: appointedAt,
      transfers: transfers,
    );
  }
}
