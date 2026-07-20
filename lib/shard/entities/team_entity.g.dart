// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TeamEntityAdapter extends TypeAdapter<TeamEntity> {
  @override
  final int typeId = 0;

  @override
  TeamEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TeamEntity(
      teamId: fields[0] as int,
      teamName: fields[1] as String,
      teamImage: fields[2] as String,
      isNational: fields[3] as bool,
      nationalRank: fields[4] as int,
      countryId: fields[5] as int,
      countryName: fields[6] as String,
      countryImage: fields[7] as String,
      leagueId: fields[8] as int,
      leagueName: fields[9] as String,
      leagueImage: fields[10] as String,
      squad: fields[11] as bool,
      standing: fields[12] as bool,
      transfers: fields[13] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, TeamEntity obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.teamId)
      ..writeByte(1)
      ..write(obj.teamName)
      ..writeByte(2)
      ..write(obj.teamImage)
      ..writeByte(3)
      ..write(obj.isNational)
      ..writeByte(4)
      ..write(obj.nationalRank)
      ..writeByte(5)
      ..write(obj.countryId)
      ..writeByte(6)
      ..write(obj.countryName)
      ..writeByte(7)
      ..write(obj.countryImage)
      ..writeByte(8)
      ..write(obj.leagueId)
      ..writeByte(9)
      ..write(obj.leagueName)
      ..writeByte(10)
      ..write(obj.leagueImage)
      ..writeByte(11)
      ..write(obj.squad)
      ..writeByte(12)
      ..write(obj.standing)
      ..writeByte(13)
      ..write(obj.transfers);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TeamEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
