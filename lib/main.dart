import 'package:flutter/material.dart';

void main() {
  runApp(const ScoreBoardApp());
}

class ScoreBoardApp extends StatelessWidget {
  const ScoreBoardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ScoreBoardPage(),
    );
  }
}

class ScoreBoardPage extends StatefulWidget {
  const ScoreBoardPage({super.key});

  @override
  State<ScoreBoardPage> createState() => _ScoreBoardPageState();
}

class _ScoreBoardPageState extends State<ScoreBoardPage> {
  int teamAScore = 0;
  int teamBScore = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Score Board"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Team A
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "team A",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text("$teamAScore", style: const TextStyle(fontSize: 60)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamAScore++;
                    });
                  },
                  child: const Text("Add Point"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (teamAScore > 0) teamAScore--;
                    });
                  },
                  child: const Text("Remove Point"),
                ),
              ],
            ),

            // Team B
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "team B",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text("$teamBScore", style: const TextStyle(fontSize: 60)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      teamBScore++;
                    });
                  },
                  child: const Text("Add Point"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (teamBScore > 0) teamBScore--;
                    });
                  },
                  child: const Text("Remove Point"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
