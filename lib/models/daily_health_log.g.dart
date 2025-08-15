// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_health_log.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DailyHealthLogAdapter extends TypeAdapter<DailyHealthLog> {
  @override
  final int typeId = 0;

  @override
  DailyHealthLog read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DailyHealthLog(
      date: fields[0] as String,
      sleepHours: fields[1] as double,
      meals: fields[2] as String,
      physicalActivity: fields[3] as String,
      symptoms: fields[4] as String,
      steps: fields[5] as int,
      heartRate: fields[6] as int,
      sleepQuality: fields[7] as double,
    );
  }

  @override
  void write(BinaryWriter writer, DailyHealthLog obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.date)
      ..writeByte(1)
      ..write(obj.sleepHours)
      ..writeByte(2)
      ..write(obj.meals)
      ..writeByte(3)
      ..write(obj.physicalActivity)
      ..writeByte(4)
      ..write(obj.symptoms)
      ..writeByte(5)
      ..write(obj.steps)
      ..writeByte(6)
      ..write(obj.heartRate)
      ..writeByte(7)
      ..write(obj.sleepQuality);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DailyHealthLogAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
