import 'package:flutter/material.dart';
import 'package:speakora/services/speech_analysis_service.dart';

class GrammarDetector extends StatefulWidget {
  const GrammarDetector({super.key});

  @override
  State<GrammarDetector> createState() => _GrammarDetectorState();
}

class _GrammarDetectorState extends State<GrammarDetector> {
  final TextEditingController _textController = TextEditingController();
  final SpeechAnalysisService _analysis = SpeechAnalysisService();
  Map<String, List<String>> _errors = {};
  List<String> _repeatedWords = [];

  void _checkGrammar() {
    final text = _textController.text;
    setState(() {
      _errors = _analysis.detectGrammarErrors(text);
      _repeatedWords = _analysis.detectRepeatedWords(text);
    });
  }

  void _clearText() {
    _textController.clear();
    setState(() {
      _errors = {};
      _repeatedWords = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grammar Detector'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: _clearText,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: TextField(
                controller: _textController,
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  hintText: 'Type or paste your text here...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade50,
                ),
                onChanged: (_) => _checkGrammar(),
              ),
            ),
            const SizedBox(height: 20),
            if (_errors.isNotEmpty || _repeatedWords.isNotEmpty)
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
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Grammar Suggestions',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),
                        if (_errors.isEmpty && _repeatedWords.isEmpty)
                          const Padding(
                            padding: EdgeInsets.all(20),
                            child: Center(
                              child: Text(
                                'No issues found! Great job! 🎉',
                                style: TextStyle(color: Colors.green),
                              ),
                            ),
                          ),
                        if (_errors.isNotEmpty)
                          ..._errors.entries.map((entry) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(10),
                                    border:
                                        Border.all(color: Colors.red.shade200),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.warning,
                                              color: Colors.red, size: 20),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Text(
                                              entry.key,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Found: ${entry.value.join(", ")}',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                              )),
                        if (_repeatedWords.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    Icon(Icons.repeat, color: Colors.orange),
                                    SizedBox(width: 8),
                                    Text(
                                      'Repeated Words Detected',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 8,
                                  children: _repeatedWords
                                      .map((word) => Chip(
                                            label: Text(word),
                                            backgroundColor:
                                                Colors.orange.shade100,
                                          ))
                                      .toList(),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
