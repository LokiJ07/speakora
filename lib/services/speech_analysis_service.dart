import 'package:speakora/core/constants/app_constants.dart';

class SpeechAnalysisService {
  int countFillerWords(String text) {
    int count = 0;
    final lowerText = text.toLowerCase();
    for (var filler in AppConstants.fillerWords) {
      final regex = RegExp(r'\b' + filler + r'\b');
      count += regex.allMatches(lowerText).length;
    }
    return count;
  }

  Map<String, List<String>> detectGrammarErrors(String text) {
    final errors = <String, List<String>>{};
    final lowerText = text.toLowerCase();

    AppConstants.grammarPatterns.forEach((pattern, suggestion) {
      final regex = RegExp(pattern, caseSensitive: false);
      if (regex.hasMatch(lowerText)) {
        if (!errors.containsKey(suggestion)) {
          errors[suggestion] = [];
        }
        final matches = regex.allMatches(lowerText);
        for (var match in matches) {
          errors[suggestion]!.add(match.group(0)!);
        }
      }
    });

    return errors;
  }

  List<String> detectRepeatedWords(String text) {
    final words = text.toLowerCase().split(RegExp(r'\s+'));
    final repeats = <String>[];

    for (int i = 0; i < words.length - 1; i++) {
      if (words[i] == words[i + 1] && words[i].length > 2) {
        if (!repeats.contains(words[i])) {
          repeats.add(words[i]);
        }
      }
    }

    return repeats;
  }

  double calculateClarityScore(
      double confidence, int grammarErrors, int fillerCount) {
    double score = confidence * 100;
    score -= grammarErrors * 5;
    score -= fillerCount * 2;
    return score.clamp(0, 100);
  }

  double calculateFluencyScore(int repeatedWords, int totalWords) {
    double score = 100.0;
    score -= repeatedWords * 4;

    if (totalWords < 10) {
      score -= 20;
    }

    return score.clamp(0, 100);
  }

  double calculateOverallScore(double clarity, double fluency) {
    return (clarity * 0.6 + fluency * 0.4).clamp(0, 100);
  }
}
