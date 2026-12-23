import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:openfashion/features/Home/view/home.dart';
import 'package:openfashion/main.dart' as app;

void main() {
  testWidgets('main runs without errors', (tester) async {
    tester.view.physicalSize = const Size(1440, 3200);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    app.main();
    await tester.pumpAndSettle();

    expect(find.byType(app.MyApp), findsOneWidget);
  });

  testWidgets('App starts without errors', (tester) async {
    tester.view.physicalSize = const Size(1440, 3200);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const app.MyApp());
    await tester.pumpAndSettle();

    expect(find.byType(app.MyApp), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.home, isA<HomeScreen>());
    expect(materialApp.debugShowCheckedModeBanner, isFalse);
  });
}
