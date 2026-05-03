import 'package:hive/hive.dart';

import '../domain/user_progress.dart';

class UserProgressModel extends UserProgress {
  const UserProgressModel({
    required super.level,
    required super.xp,
    required super.unlockedCategories,
    required super.totalScore,
  });

  factory UserProgressModel.initial() {
    return const UserProgressModel(
      level: 1,
      xp: 0,
      totalScore: 0,
      unlockedCategories: ['Ancien Testament', 'Nouveau Testament', 'Psaumes'],
    );
  }

  factory UserProgressModel.fromDomain(UserProgress progress) {
    return UserProgressModel(
      level: progress.level,
      xp: progress.xp,
      unlockedCategories: progress.unlockedCategories,
      totalScore: progress.totalScore,
    );
  }
}

class UserProgressModelAdapter extends TypeAdapter<UserProgressModel> {
  @override
  final int typeId = 4;

  @override
  UserProgressModel read(BinaryReader reader) {
    final numFields = reader.readByte();
    var i = 0;
    int? level;
    int? xp;
    List<String>? unlockedCategories;
    int? totalScore;

    while (i < numFields) {
      final key = reader.readByte();
      switch (key) {
        case 0:
          level = reader.read() as int;
        case 1:
          xp = reader.read() as int;
        case 2:
          unlockedCategories = (reader.read() as List).cast<String>();
        case 3:
          totalScore = reader.read() as int?;
        default:
          reader.read();
      }
      i++;
    }

    return UserProgressModel(
      level: level ?? 1,
      xp: xp ?? 0,
      unlockedCategories: unlockedCategories ?? [],
      totalScore: totalScore ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, UserProgressModel obj) {
    writer
      ..writeByte(4)
      ..writeByte(0)
      ..write(obj.level)
      ..writeByte(1)
      ..write(obj.xp)
      ..writeByte(2)
      ..write(obj.unlockedCategories)
      ..writeByte(3)
      ..write(obj.totalScore);
  }
}
