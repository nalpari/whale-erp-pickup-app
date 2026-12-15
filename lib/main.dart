import 'package:flutter/material.dart';

// 기본 설정만 들어간 상태다. 앱 형태(설치형 앱 / 웹뷰 껍데기)가 정해지면 이 화면을 바꾼다(docs/progress.md).
void main() {
  runApp(const PickupApp());
}

class PickupApp extends StatelessWidget {
  const PickupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: '웨일ERP 픽업',
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('웨일ERP 픽업'))),
    );
  }
}
