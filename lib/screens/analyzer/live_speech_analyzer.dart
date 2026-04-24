import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speakora/services/speech_analysis_service.dart';
import 'package:speakora/models/speech_analysis_model.dart';
import 'package:speakora/services/local_storage_service.dart';
import 'package:speakora/providers/user_provider.dart';
import 'package:speakora/core/utils/time_utils.dart';

class LiveSpeechAnalyzer extends ConsumerStatefulWidget {
  const LiveSpeechAnalyzer({super.key});

  @override
  ConsumerState<LiveSpeechAnalyzer> createState() => _LiveSpeechAnalyzerState();
}

class _LiveSpeechAnalyzerState extends ConsumerState<LiveSpeechAnalyzer> {
  final SpeechToText _speech = SpeechToText();
  final SpeechAnalysisService _analysis = SpeechAnalysisService();
  bool _isListening = false;
  String _text = '';
  double _confidence = 0.0;
  SpeechAnalysisModel? _lastAnalysis;

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    final status = await Permission.microphone.request();
    if (status.isGranted) {
      await _speech.initialize(
        onStatus: (status) {
          if (status == 'notListening' && _isListening) {
            setState(() {
              _isListening = false;
            });
            _analyzeText();
          }
        },
        onError: (error) {
          setState(() {
            _isListening = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: ${error.errorMsg}')),
          );
        },
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Microphone permission is required')),
      );
    }
  }

  void _startListening() async {
    _text = '';
    _confidence = 0.0;
    setState(() {});

    bool available = await _speech.initialize();
    if (available) {
      setState(() {
        _isListening = true;
      });
      _speech.listen(
        onResult: (result) {
          setState(() {
            _text = result.recognizedWords;
            _confidence = result.confidence;
          });
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 2),
      );
    }
  }

  void _stopListening() {
    _speech.stop();
    setState(() {
      _isListening = false;
    });
    _analyzeText();
  }

  Future<void> _analyzeText() async {
    if (_text.isEmpty) return;

    final fillerCount = _analysis.countFillerWords(_text);
    final grammarErrors = _analysis.detectGrammarErrors(_text);
    final repeatedWords = _analysis.detectRepeatedWords(_text);
    final clarityScore = _analysis.calculateClarityScore(
      _confidence,
      grammarErrors.length,
      fillerCount,
    );
    final fluencyScore = _analysis.calculateFluencyScore(
      repeatedWords.length,
      _text.split(' ').length,
    );
    final overallScore =
        _analysis.calculateOverallScore(clarityScore, fluencyScore);

    final analysis = SpeechAnalysisModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      timestamp: TimeUtils.nowInPhilippines,
      transcript: _text,
      confidence: _confidence,
      fillerCount: fillerCount,
      grammarErrors: grammarErrors.length,
      repeatedWords: repeatedWords.length,
      pauseDuration: 0.0,
      totalWords: _text.split(' ').length,
      clarityScore: clarityScore,
      fluencyScore: fluencyScore,
      overallScore: overallScore,
    );

    await LocalStorageService.saveAnalysis(analysis);

    final user = ref.read(userProvider);
    if (user != null) {
      final xpGained = (overallScore / 10).round();
      await ref.read(userProvider.notifier).addXp(xpGained);
      await ref.read(userProvider.notifier).incrementSession(2, overallScore);
    }

    setState(() {
      _lastAnalysis = analysis;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Speakora Analyzer'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Transcript',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Text(
                          _text.isEmpty
                              ? 'Tap the microphone to start speaking...'
                              : _text,
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    if (_confidence > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          'Confidence: ${(_confidence * 100).toStringAsFixed(0)}%',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (_lastAnalysis != null) ...[
              const SizedBox(height: 20),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Analysis Results',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 15),
                      _buildMetricRow(
                        'Overall Score',
                        '${_lastAnalysis!.overallScore.toStringAsFixed(0)}%',
                        _lastAnalysis!.overallScore / 100,
                      ),
                      _buildMetricRow(
                        'Clarity',
                        '${_lastAnalysis!.clarityScore.toStringAsFixed(0)}%',
                        _lastAnalysis!.clarityScore / 100,
                      ),
                      _buildMetricRow(
                        'Fluency',
                        '${_lastAnalysis!.fluencyScore.toStringAsFixed(0)}%',
                        _lastAnalysis!.fluencyScore / 100,
                      ),
                      const Divider(),
                      _buildStatRow(
                        'Filler Words',
                        _lastAnalysis!.fillerCount.toString(),
                        Icons.circle,
                      ),
                      _buildStatRow(
                        'Grammar Errors',
                        _lastAnalysis!.grammarErrors.toString(),
                        Icons.warning,
                      ),
                      _buildStatRow(
                        'Repeated Words',
                        _lastAnalysis!.repeatedWords.toString(),
                        Icons.repeat,
                      ),
                      _buildStatRow(
                        'Total Words',
                        _lastAnalysis!.totalWords.toString(),
                        Icons.text_fields,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            GestureDetector(
              onTap: _isListening ? _stopListening : _startListening,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: _isListening
                      ? const LinearGradient(
                          colors: [Colors.red, Colors.redAccent],
                        )
                      : const LinearGradient(
                          colors: [Colors.green, Colors.greenAccent],
                        ),
                  boxShadow: [
                    BoxShadow(
                      color: (_isListening ? Colors.red : Colors.green)
                          .withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Icon(
                  _isListening ? Icons.stop : Icons.mic,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              _isListening ? 'Listening...' : 'Tap to start',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricRow(String label, String value, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 14)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey.shade200,
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontSize: 14)),
          const Spacer(),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
