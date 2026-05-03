import 'package:hive/hive.dart';

import '../domain/question.dart';

class QuestionModel extends Question {
  const QuestionModel({
    required super.id,
    required super.type,
    required super.question,
    required super.hints,
    required super.answer,
    required super.acceptedAnswers,
    required super.verseReference,
    required super.fullVerse,
    required super.explanation,
    required super.category,
    required super.difficulty,
  });

  factory QuestionModel.fromDomain(Question question) {
    return QuestionModel(
      id: question.id,
      type: question.type,
      question: question.question,
      hints: question.hints,
      answer: question.answer,
      acceptedAnswers: question.acceptedAnswers,
      verseReference: question.verseReference,
      fullVerse: question.fullVerse,
      explanation: question.explanation,
      category: question.category,
      difficulty: question.difficulty,
    );
  }
}

class QuestionTypeAdapter extends TypeAdapter<QuestionType> {
  @override
  final int typeId = 1;

  @override
  QuestionType read(BinaryReader reader) {
    return QuestionType.values[reader.readByte()];
  }

  @override
  void write(BinaryWriter writer, QuestionType obj) {
    writer.writeByte(obj.index);
  }
}

class QuestionDifficultyAdapter extends TypeAdapter<QuestionDifficulty> {
  @override
  final int typeId = 2;

  @override
  QuestionDifficulty read(BinaryReader reader) {
    return QuestionDifficulty.values[reader.readByte()];
  }

  @override
  void write(BinaryWriter writer, QuestionDifficulty obj) {
    writer.writeByte(obj.index);
  }
}

class QuestionModelAdapter extends TypeAdapter<QuestionModel> {
  @override
  final int typeId = 3;

  @override
  QuestionModel read(BinaryReader reader) {
    final numFields = reader.readByte();
    var i = 0;
    String? id;
    QuestionType? type;
    String? question;
    List<String>? hints;
    String? answer;
    String? explanation;
    String? category;
    QuestionDifficulty? difficulty;
    List<String>? acceptedAnswers;
    String? verseReference;
    String? fullVerse;

    while (i < numFields) {
      final key = reader.readByte();
      switch (key) {
        case 0:
          id = reader.read() as String;
        case 1:
          type = reader.read() as QuestionType;
        case 2:
          question = reader.read() as String;
        case 3:
          hints = (reader.read() as List).cast<String>();
        case 4:
          answer = reader.read() as String;
        case 5:
          explanation = reader.read() as String;
        case 6:
          category = reader.read() as String;
        case 7:
          difficulty = reader.read() as QuestionDifficulty;
        case 8:
          acceptedAnswers = (reader.read() as List?)?.cast<String>();
        case 9:
          verseReference = reader.read() as String?;
        case 10:
          fullVerse = reader.read() as String?;
        default:
          reader.read();
      }
      i++;
    }

    return QuestionModel(
      id: id ?? '',
      type: type ?? QuestionType.whoAmI,
      question: question ?? '',
      hints: hints ?? [],
      answer: answer ?? '',
      explanation: explanation ?? '',
      category: category ?? '',
      difficulty: difficulty ?? QuestionDifficulty.easy,
      acceptedAnswers: acceptedAnswers ?? [],
      verseReference: verseReference ?? '',
      fullVerse: fullVerse ?? '',
    );
  }

  @override
  void write(BinaryWriter writer, QuestionModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.type)
      ..writeByte(2)
      ..write(obj.question)
      ..writeByte(3)
      ..write(obj.hints)
      ..writeByte(4)
      ..write(obj.answer)
      ..writeByte(5)
      ..write(obj.explanation)
      ..writeByte(6)
      ..write(obj.category)
      ..writeByte(7)
      ..write(obj.difficulty)
      ..writeByte(8)
      ..write(obj.acceptedAnswers)
      ..writeByte(9)
      ..write(obj.verseReference)
      ..writeByte(10)
      ..write(obj.fullVerse);
  }
}
