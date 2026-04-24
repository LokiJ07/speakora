import 'package:speakora/core/utils/time_utils.dart';

class SpeechAnalysisModel {
  final String id;
  final DateTime timestamp;
  final String transcript;
  final double confidence;
  final int fillerCount;
  final int grammarErrors;
  final int repeatedWords;
  final double pauseDuration;
  final int totalWords;
  final double clarityScore;
  final double fluencyScore;
  final double overallScore;

  SpeechAnalysisModel({
    required this.id,
    required this.timestamp,
    required this.transcript,
    required this.confidence,
    required this.fillerCount,
    required this.grammarErrors,
    required this.repeatedWords,
    required this.pauseDuration,
    required this.totalWords,
    required this.clarityScore,
    required this.fluencyScore,
    required this.overallScore,
  });

  String get formattedTimestamp {
    return TimeUtils.formatDateTime(timestamp);
  }

  String get formattedDate {
    return TimeUtils.formatDate(timestamp);
  }

  String get formattedTime {
    return TimeUtils.formatTime(timestamp);
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'timestamp': timestamp.toIso8601String(),
        'transcript': transcript,
        'confidence': confidence,
        'fillerCount': fillerCount,
        'grammarErrors': grammarErrors,
        'repeatedWords': repeatedWords,
        'pauseDuration': pauseDuration,
        'totalWords': totalWords,
        'clarityScore': clarityScore,
        'fluencyScore': fluencyScore,
        'overallScore': overallScore,
      };

  factory SpeechAnalysisModel.fromJson(Map<String, dynamic> json) =>
      SpeechAnalysisModel(
        id: json['id'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        transcript: json['transcript'] as String,
        confidence: (json['confidence'] as num).toDouble(),
        fillerCount: json['fillerCount'] as int,
        grammarErrors: json['grammarErrors'] as int,
        repeatedWords: json['repeatedWords'] as int,
        pauseDuration: (json['pauseDuration'] as num).toDouble(),
        totalWords: json['totalWords'] as int,
        clarityScore: (json['clarityScore'] as num).toDouble(),
        fluencyScore: (json['fluencyScore'] as num).toDouble(),
        overallScore: (json['overallScore'] as num).toDouble(),
      );
}
