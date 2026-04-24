import 'package:speakora/models/speech_analysis_model.dart';
import 'package:speakora/services/local_storage_service.dart';

class AnalyticsTracker {
  static Future<void> trackSession(SpeechAnalysisModel analysis) async {
    await LocalStorageService.saveAnalysis(analysis);
  }

  static double calculateAverageScore(List<SpeechAnalysisModel> analyses) {
    if (analyses.isEmpty) return 0.0;
    double total = 0.0;
    for (var analysis in analyses) {
      total += analysis.overallScore;
    }
    return total / analyses.length;
  }

  static Map<String, dynamic> getWeeklyStats(
      List<SpeechAnalysisModel> analyses) {
    final now = DateTime.now();
    final weekAgo = now.subtract(const Duration(days: 7));

    final weeklyAnalyses =
        analyses.where((a) => a.timestamp.isAfter(weekAgo)).toList();

    return {
      'totalSessions': weeklyAnalyses.length,
      'averageScore': calculateAverageScore(weeklyAnalyses),
      'totalMinutes': weeklyAnalyses.length * 2,
      'bestScore': weeklyAnalyses.isNotEmpty
          ? weeklyAnalyses
              .map((a) => a.overallScore)
              .reduce((a, b) => a > b ? a : b)
          : 0.0,
    };
  }

  static Map<String, int> getFillerWordStats(
      List<SpeechAnalysisModel> analyses) {
    final fillerStats = <String, int>{};
    final fillerWords = ['um', 'uh', 'like', 'actually', 'basically'];

    for (var filler in fillerWords) {
      fillerStats[filler] = 0;
    }

    for (var analysis in analyses) {
      final lowerText = analysis.transcript.toLowerCase();
      for (var filler in fillerWords) {
        final count =
            RegExp(r'\b' + filler + r'\b').allMatches(lowerText).length;
        fillerStats[filler] = (fillerStats[filler] ?? 0) + count;
      }
    }

    return fillerStats;
  }
}
