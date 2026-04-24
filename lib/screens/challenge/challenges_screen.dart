import 'package:flutter/material.dart';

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
}

class ChallengesScreen extends StatefulWidget {
  const ChallengesScreen({super.key});

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  final List<ChallengeModel> _dailyChallenges = [
    ChallengeModel(
      id: '1',
      title: 'Morning Warmup',
      description: 'Speak for 2 minutes without fillers',
      type: ChallengeType.speech,
      targetValue: 120,
      xpReward: 50,
      date: DateTime.now(),
    ),
    ChallengeModel(
      id: '2',
      title: 'Grammar Master',
      description: 'Complete grammar check with 90% score',
      type: ChallengeType.grammar,
      targetValue: 90,
      xpReward: 75,
      date: DateTime.now(),
    ),
    ChallengeModel(
      id: '3',
      title: 'Vocabulary Builder',
      description: 'Use 10 new words in your speech',
      type: ChallengeType.vocabulary,
      targetValue: 10,
      xpReward: 60,
      date: DateTime.now(),
    ),
  ];

  void _claimReward(ChallengeModel challenge) {
    setState(() {
      challenge.isCompleted = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('+${challenge.xpReward} XP Earned! 🎉'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Challenges'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _dailyChallenges.length,
        itemBuilder: (context, index) {
          final challenge = _dailyChallenges[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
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
            child: Stack(
              children: [
                if (challenge.isCompleted)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Completed',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: _getChallengeColor(challenge.type)
                                  .withOpacity(0.1),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              _getChallengeIcon(challenge.type),
                              color: _getChallengeColor(challenge.type),
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  challenge.title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  challenge.description,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      LinearProgressIndicator(
                        value:
                            challenge.currentProgress / challenge.targetValue,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          _getChallengeColor(challenge.type),
                        ),
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Progress: ${challenge.currentProgress}/${challenge.targetValue}',
                            style: const TextStyle(fontSize: 12),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text('${challenge.xpReward} XP'),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      if (!challenge.isCompleted)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Challenge started! Good luck!'),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  _getChallengeColor(challenge.type),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Start Challenge'),
                          ),
                        )
                      else
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () => _claimReward(challenge),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.green,
                              side: const BorderSide(color: Colors.green),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Claim Reward'),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  IconData _getChallengeIcon(ChallengeType type) {
    switch (type) {
      case ChallengeType.speech:
        return Icons.mic;
      case ChallengeType.grammar:
        return Icons.spellcheck;
      case ChallengeType.vocabulary:
        return Icons.menu_book;
    }
  }

  Color _getChallengeColor(ChallengeType type) {
    switch (type) {
      case ChallengeType.speech:
        return Colors.purple;
      case ChallengeType.grammar:
        return Colors.blue;
      case ChallengeType.vocabulary:
        return Colors.green;
    }
  }
}
