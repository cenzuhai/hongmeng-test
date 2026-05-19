import 'package:flutter/material.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({required this.contentId, super.key});

  final String contentId;

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  int watchedSec = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Player: ${widget.contentId}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const AspectRatio(
              aspectRatio: 16 / 9,
              child: ColoredBox(
                color: Colors.black12,
                child: Center(child: Icon(Icons.ondemand_video, size: 64)),
              ),
            ),
            const SizedBox(height: 16),
            Text('已观看: $watchedSec 秒'),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: () => setState(() => watchedSec += 30),
              child: const Text('模拟观看 +30秒'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _showLearningTask(context),
              child: const Text('模拟播放完成（弹学习题）'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showLearningTask(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('学习任务'),
          content: const Text('1 + 2 = ?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('3'),
            ),
          ],
        );
      },
    );
  }
}
