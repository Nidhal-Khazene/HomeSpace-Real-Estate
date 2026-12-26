// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recent_search_entity.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class RecentSearchEntityAdapter extends TypeAdapter<RecentSearchEntity> {
  @override
  final int typeId = 1;

  @override
  RecentSearchEntity read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return RecentSearchEntity(
      query: fields[0] as String,
      searchedAt: fields[1] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, RecentSearchEntity obj) {
    writer
      ..writeByte(2)
      ..writeByte(0)
      ..write(obj.query)
      ..writeByte(1)
      ..write(obj.searchedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RecentSearchEntityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
