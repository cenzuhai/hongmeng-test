import 'package:flutter/material.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('学习报告')),
      body: const Center(
        child: Text('V0.1: 展示本地统计的观看时长与答题完成率'),
      ),
    );
  }
}
