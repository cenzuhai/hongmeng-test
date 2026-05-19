import 'dart:math';

import 'package:flutter/material.dart';

class ParentGatePage extends StatefulWidget {
  const ParentGatePage({super.key});

  @override
  State<ParentGatePage> createState() => _ParentGatePageState();
}

class _ParentGatePageState extends State<ParentGatePage> {
  late int a;
  late int b;
  final TextEditingController controller = TextEditingController();
  String? error;

  @override
  void initState() {
    super.initState();
    _regenerate();
  }

  void _regenerate() {
    final rng = Random();
    a = 10 + rng.nextInt(20);
    b = 1 + rng.nextInt(9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('家长验证')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('请完成算术题：$a - $b = ?'),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(errorText: error),
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: _submit, child: const Text('验证')),
          ],
        ),
      ),
    );
  }

  void _submit() {
    final input = int.tryParse(controller.text.trim());
    if (input == a - b) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('验证通过，可进入家长设置（待接入）')),
      );
      return;
    }

    setState(() {
      error = '答案错误，请重试';
      _regenerate();
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
