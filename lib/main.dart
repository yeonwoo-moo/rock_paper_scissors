import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GamePage(),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage>
    with SingleTickerProviderStateMixin {
  final List<String> choices = ["✌️", "✊", "✋"];
  final List<String> names = ["가위", "바위", "보"];

  String computerChoice = "?";
  String result = "시작!";
  int userScore = 0;
  int comScore = 0;

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _animation = Tween<double>(begin: 0, end: 10)
        .chain(CurveTween(curve: Curves.elasticIn))
        .animate(_controller);
  }

  void play(int userIndex) {
    _controller.forward(from: 0);

    int comIndex = Random().nextInt(3);

    String user = names[userIndex];
    String com = names[comIndex];

    String newResult;

    if (userIndex == comIndex) {
      newResult = "무승부 😐";
    } else if ((userIndex == 0 && comIndex == 2) ||
        (userIndex == 1 && comIndex == 0) ||
        (userIndex == 2 && comIndex == 1)) {
      newResult = "승리 🎉";
      userScore++;
    } else {
      newResult = "패배 😢";
      comScore++;
    }

    setState(() {
      computerChoice = choices[comIndex];
      result = newResult;
    });
  }

  Color getResultColor() {
    if (result.contains("승리")) return Colors.green;
    if (result.contains("패배")) return Colors.red;
    return Colors.grey;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        title: const Text("가위바위보 게임"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 점수
            Text(
              "나 $userScore : $comScore 컴퓨터",
              style: const TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 30),

            // 컴퓨터 선택 (애니메이션)
            AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(_animation.value, 0),
                  child: Text(
                    computerChoice,
                    style: const TextStyle(fontSize: 80),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // 결과
            Text(
              result,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: getResultColor(),
              ),
            ),

            const SizedBox(height: 40),

            // 버튼 3개
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(20),
                      textStyle: const TextStyle(fontSize: 30),
                    ),
                    onPressed: () => play(index),
                    child: Text(choices[index]),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}