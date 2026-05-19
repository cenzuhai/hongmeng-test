import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _mockCards = <Map<String, String>>[
    {'id': 'c1', 'title': '字母启蒙 ABC'},
    {'id': 'c2', 'title': '儿童英语儿歌'},
    {'id': 'c3', 'title': '趣味数学 1-10'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kids Edu Home'),
        actions: <Widget>[
          IconButton(
            onPressed: () => context.pushNamed('parentGate'),
            icon: const Icon(Icons.lock_outline),
            tooltip: 'Parent Gate',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _mockCards.length,
        itemBuilder: (BuildContext context, int index) {
          final item = _mockCards[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.play_arrow)),
              title: Text(item['title'] ?? ''),
              subtitle: const Text('点击播放并进入学习任务'),
              onTap: () => context.pushNamed(
                'player',
                pathParameters: <String, String>{'contentId': item['id'] ?? ''},
              ),
            ),
          );
        },
      ),
    );
  }
}
