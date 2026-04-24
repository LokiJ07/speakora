import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:speakora/models/user_model.dart';
import 'package:speakora/models/speech_analysis_model.dart';
import 'package:speakora/core/constants/app_constants.dart';

class LocalStorageService {
  static late Box _userBox;
  static late Box _analyticsBox;
  static late Box _settingsBox;

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);

    // Open boxes without adapters - we'll store JSON maps
    _userBox = await Hive.openBox(AppConstants.userBox);
    _analyticsBox = await Hive.openBox(AppConstants.analyticsBox);
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
  }

  static Future<void> saveUser(UserModel user) async {
    await _userBox.put(AppConstants.keyUserId, user.toJson());
  }

  static Future<UserModel?> getUser() async {
    final userJson = _userBox.get(AppConstants.keyUserId);
    if (userJson != null && userJson is Map<String, dynamic>) {
      return UserModel.fromJson(userJson);
    }
    return null;
  }

  static Future<void> saveAnalysis(SpeechAnalysisModel analysis) async {
    await _analyticsBox.put(analysis.id, analysis.toJson());
  }

  static List<SpeechAnalysisModel> getAllAnalyses() {
    final analyses = <SpeechAnalysisModel>[];
    for (var key in _analyticsBox.keys) {
      final analysisJson = _analyticsBox.get(key);
      if (analysisJson != null && analysisJson is Map<String, dynamic>) {
        analyses.add(SpeechAnalysisModel.fromJson(analysisJson));
      }
    }
    analyses.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return analyses;
  }

  static Future<void> clearAllData() async {
    await _userBox.clear();
    await _analyticsBox.clear();
    await _settingsBox.clear();
  }
}
