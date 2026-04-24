enum ChallengeType {
  speech,
  grammar,
  vocabulary,
}

class ChallengeModel {
  final String id;
  final String title;
  final String description;
  final ChallengeType type;
  final int targetValue;
  final int xpReward;
  bool isCompleted;
  int currentProgress;
  final DateTime date;

  ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.targetValue,
    required this.xpReward,
    this.isCompleted = false,
    this.currentProgress = 0,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'type': type.index,
        'targetValue': targetValue,
        'xpReward': xpReward,
        'isCompleted': isCompleted,
        'currentProgress': currentProgress,
        'date': date.toIso8601String(),
      };

  factory ChallengeModel.fromJson(Map<String, dynamic> json) => ChallengeModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        type: ChallengeType.values[json['type'] as int],
        targetValue: json['targetValue'] as int,
        xpReward: json['xpReward'] as int,
        isCompleted: json['isCompleted'] as bool,
        currentProgress: json['currentProgress'] as int,
        date: DateTime.parse(json['date'] as String),
      );
}
