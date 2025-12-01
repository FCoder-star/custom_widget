// Flutter 自定义 Widget 学习项目测试

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:custom_widget/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app title is displayed
    expect(find.text('Flutter 自定义 Widget 学习'), findsOneWidget);

    // Verify that the learning path card is displayed
    expect(find.text('学习路径'), findsOneWidget);
  });
}
