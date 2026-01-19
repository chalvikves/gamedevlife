part of 'life_rule.dart';

class LifeRuleAdapter extends TypeAdapter<LifeRule> {
  @override
  final int typeId = 5;

  @override
  LifeRule read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return LifeRule(
      id: fields[0] as String,
      number: fields[1] as int,
      title: fields[2] as String,
      description: fields[3] as String,
      icon: fields[4] as String,
      unlockLevel: fields[5] as int,
      unlocked: fields[6] as bool,
    );
  }

  @override
  void write(BinaryWriter writer, LifeRule obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.number)
      ..writeByte(2)
      ..write(obj.title)
      ..writeByte(3)
      ..write(obj.description)
      ..writeByte(4)
      ..write(obj.icon)
      ..writeByte(5)
      ..write(obj.unlockLevel)
      ..writeByte(6)
      ..write(obj.unlocked);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LifeRuleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
