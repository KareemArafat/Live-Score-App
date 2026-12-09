class EventEntity {
  final int teamId;
  final int memberId;
  final int playerId;
  final String playerName;
  final String playerImage;
  final int? extraPlayerId;
  final String? extraPlayerName;
  final String? extraPlayerImage;
  final String eventName;
  final String? eventDetails;
  final int time;

  EventEntity({
    required this.teamId,
    required this.memberId,
    required this.playerId,
    required this.playerName,
    required this.playerImage,
    required this.extraPlayerId,
    required this.extraPlayerName,
    required this.extraPlayerImage,
    required this.eventName,
    required this.eventDetails,
    required this.time,
  });
}
