import 'package:live_score_app/core/api/api_const.dart';
import 'package:live_score_app/features/players/domain/entities/player_competition_stats_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_profile_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_season_competition_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_stat_row_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_transfer_entity.dart';
import 'package:live_score_app/features/players/domain/entities/player_trophy_entity.dart';

class PlayerProfileModel {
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

  PlayerProfileModel({
    required this.id,
    required this.name,
    required this.age,
    required this.height,
    required this.preferredFoot,
    required this.birthdate,
    required this.jerseyNum,
    required this.contractUntil,
    required this.bio,
    required this.nationalTeamText,
    required this.positionName,
    required this.formationPositionName,
    required this.nationalityName,
    required this.countryCode,
    required this.countryId,
    required this.clubId,
    required this.clubName,
    required this.nationalTeamId,
    required this.nationalTeamName,
    required this.mainLeagueId,
    required this.competitionStats,
    required this.trophies,
    required this.transfers,
    required this.seasonCompetitions,
  });

  final int? id;
  final String? name;
  final int? age;
  final String height;
  final String preferredFoot;
  final String birthdate;
  final int? jerseyNum;
  final String contractUntil;
  final String bio;
  final String nationalTeamText;
  final String positionName;
  final String formationPositionName;
  final String nationalityName;
  final String countryCode;
  final int countryId;
  final int? clubId;
  final String clubName;
  final int? nationalTeamId;
  final String nationalTeamName;
  final int? mainLeagueId;
  final List<PlayerCompetitionStatsEntity> competitionStats;
  final List<PlayerTrophyEntity> trophies;
  final List<PlayerTransferEntity> transfers;
  final List<PlayerSeasonCompetitionEntity> seasonCompetitions;

  factory PlayerProfileModel.fromJson(
    Map<String, dynamic> json, {
    Map<int, String> clubNames = const <int, String>{},
  }) {
    final List athletes = json["athletes"] as List? ?? [];
    final Map<String, dynamic> athlete = athletes.isEmpty
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(athletes.first as Map);
    final List competitors = json["competitors"] as List? ?? [];
    final List countries = json["countries"] as List? ?? [];
    final int? nationalityId = (athlete["nationalityId"] as num?)?.toInt();
    String countryCode = '';
    for (final item in countries) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
      if (map["id"] == nationalityId) {
        countryCode = map["code"]?.toString() ?? '';
      }
    }

    Map<String, dynamic> competitorOf(int? id) {
      for (final item in competitors) {
        final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
        if (map["id"] == id) return map;
      }
      return <String, dynamic>{};
    }

    final int? clubId = (athlete["clubId"] as num?)?.toInt();
    final int? nationalTeamId = (athlete["nationalTeamId"] as num?)?.toInt();
    final Map<String, dynamic> club = competitorOf(clubId);
    final Map<String, dynamic> nationalTeam = competitorOf(nationalTeamId);
    final position = athlete["position"];
    final formationPosition = athlete["formationPosition"];

    String height = '';
    String preferredFoot = '';
    String birthdate = '';
    final List details = athlete["playerDetails"] as List? ?? [];
    for (final item in details) {
      final Map<String, dynamic> detail = Map<String, dynamic>.from(
        item as Map,
      );
      final String title = detail["title"]?.toString() ?? '';
      final String value = detail["value"]?.toString() ?? '';
      final String lower = title.toLowerCase();
      if (lower == 'height') height = value;
      if (lower.contains('foot')) preferredFoot = value;
      if (RegExp(r'^[0-9]{1,2}/[0-9]{1,2}/[0-9]{4}$').hasMatch(title)) {
        birthdate = _longDate(
          DateTime.tryParse(
            "${title.substring(6)}-${title.substring(3, 5)}-${title.substring(0, 2)}",
          ),
        );
      }
    }

    final List<PlayerCompetitionStatsEntity> competitionStats = [];
    final List highlightStats = athlete["highlightStats"] as List? ?? [];
    for (final item in highlightStats) {
      final Map<String, dynamic> competition = Map<String, dynamic>.from(
        item as Map,
      );
      final List stats = competition["stats"] as List? ?? [];
      final List<PlayerStatRowEntity> rows = [];
      for (final stat in stats) {
        final Map<String, dynamic> map = Map<String, dynamic>.from(stat as Map);
        rows.add(
          PlayerStatRowEntity(
            categoryId: (map["categoryId"] as num?)?.toInt() ?? 0,
            statName: map["name"]?.toString() ?? '',
            value: map["value"]?.toString() ?? '',
          ),
        );
      }
      competitionStats.add(
        PlayerCompetitionStatsEntity(
          competitionId: (competition["competitionId"] as num?)?.toInt() ?? 0,
          competitionName: competition["name"]?.toString() ?? '',
          stats: rows,
        ),
      );
    }

    final List<PlayerTrophyEntity> trophies = [];
    final Map<String, dynamic> trophyBlock = athlete["trophies"] == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(athlete["trophies"] as Map);
    final List trophyCategories = trophyBlock["categories"] as List? ?? [];
    for (final category in trophyCategories) {
      final List items =
          Map<String, dynamic>.from(category as Map)["trophies"] as List? ?? [];
      for (final item in items) {
        final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
        final Object? display = map["displayName"] ?? map["name"];
        trophies.add(
          PlayerTrophyEntity(
            competitionId: (map["competitionId"] as num?)?.toInt() ?? 0,
            name: display?.toString() ?? '',
            count: (map["count"] as num?)?.toInt() ?? 0,
          ),
        );
      }
    }

    final List<PlayerTransferEntity> transfers = [];
    for (final item in athlete["transfers"] as List? ?? []) {
      final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
      final int transferClubId = (map["competitorId"] as num?)?.toInt() ?? 0;
      transfers.add(
        PlayerTransferEntity(
          title: map["transferTitle"]?.toString() ?? '',
          date: DateTime.tryParse(map["date"]?.toString() ?? ''),
          clubId: transferClubId,
          clubName: clubNames[transferClubId] ?? '',
          clubImage: ApiConst.teamImage(transferClubId),
        ),
      );
    }

    final List<PlayerSeasonCompetitionEntity> seasonCompetitions = [];
    final Map<String, dynamic> careerStats = athlete["careerStats"] == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(athlete["careerStats"] as Map);
    final List seasons = careerStats["seasons"] as List? ?? [];
    if (seasons.isNotEmpty) {
      final Map<String, dynamic> season = Map<String, dynamic>.from(
        seasons.first as Map,
      );
      final Map<String, dynamic> seasonStats = season["stats"] == null
          ? <String, dynamic>{}
          : Map<String, dynamic>.from(season["stats"] as Map);
      final List categories = seasonStats["categories"] as List? ?? [];
      final List tables = seasonStats["tables"] as List? ?? [];
      for (int i = 0; i < tables.length; i++) {
        final Map<String, dynamic> table = Map<String, dynamic>.from(
          tables[i] as Map,
        );
        final String categoryName = i < categories.length
            ? Map<String, dynamic>.from(
                    categories[i] as Map,
                  )["name"]?.toString() ??
                  ''
            : '';
        for (final row in table["rows"] as List? ?? []) {
          final Map<String, dynamic> map = Map<String, dynamic>.from(
            row as Map,
          );
          seasonCompetitions.add(
            PlayerSeasonCompetitionEntity(
              categoryName: categoryName,
              competitionId: (map["entityId"] as num?)?.toInt() ?? 0,
              competitionName: map["title"]?.toString() ?? '',
            ),
          );
        }
      }
    }

    return PlayerProfileModel(
      id: (athlete["id"] as num?)?.toInt(),
      name: athlete["name"]?.toString(),
      age: (athlete["age"] as num?)?.toInt(),
      height: height,
      preferredFoot: preferredFoot,
      birthdate: birthdate,
      jerseyNum: (athlete["jerseyNum"] as num?)?.toInt(),
      contractUntil: _date(athlete["contractUntil"]?.toString()),
      bio: athlete["shortBio"]?.toString() ?? '',
      nationalTeamText: athlete["nationalTeamStatsText"]?.toString() ?? '',
      positionName: position is Map ? position["name"]?.toString() ?? '' : '',
      formationPositionName: formationPosition is Map
          ? formationPosition["name"]?.toString() ?? ''
          : '',
      nationalityName: athlete["nationalityName"]?.toString() ?? '',
      countryCode: countryCode,
      countryId: nationalityId ?? 0,
      clubId: clubId,
      clubName: club["name"]?.toString() ?? '',
      nationalTeamId: nationalTeamId,
      nationalTeamName: nationalTeam["name"]?.toString() ?? '',
      mainLeagueId: (club["mainCompetitionId"] as num?)?.toInt(),
      competitionStats: competitionStats,
      trophies: trophies,
      transfers: transfers,
      seasonCompetitions: seasonCompetitions,
    );
  }

  static String _longDate(DateTime? date) {
    if (date == null) return '';
    return "${months[date.month - 1]} ${date.day}, ${date.year}";
  }

  static String _date(String? raw) {
    final DateTime? date = DateTime.tryParse(raw ?? '');
    if (date == null) return '';
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    final String year = (date.year % 100).toString().padLeft(2, '0');
    return "$day/$month/$year";
  }

  PlayerProfileEntity toEntity() {
    final int player = id ?? 0;
    final int club = clubId ?? 0;
    final int nationalTeam = nationalTeamId ?? 0;
    return PlayerProfileEntity(
      playerId: player,
      playerName: name ?? '',
      playerImage: ApiConst.playerTeamImage(player),
      nationalPlayerImage: ApiConst.playerNationalImage(player),
      age: age,
      height: height,
      preferredFoot: preferredFoot,
      birthdate: birthdate,
      jerseyNum: jerseyNum,
      contractUntil: contractUntil,
      bio: bio,
      nationalTeamText: nationalTeamText,
      positionName: positionName,
      formationPositionName: formationPositionName,
      nationalityName: nationalityName,
      countryCode: countryCode,
      countryId: countryId,
      clubId: club,
      clubName: clubName,
      clubImage: ApiConst.teamImage(club),
      nationalTeamId: nationalTeam,
      nationalTeamName: nationalTeamName,
      mainLeagueId: mainLeagueId ?? 0,
      competitionStats: competitionStats,
      trophies: trophies,
      transfers: transfers,
      seasonCompetitions: seasonCompetitions,
    );
  }
}
