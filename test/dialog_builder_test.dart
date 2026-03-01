import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dialog_builder/dialog_builder.dart';

void main() {
  testWidgets('BaseDialog renders properly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: BaseDialog(
            icon: Icons.abc,
            color: Colors.red,
            config: DialogConfig(
              title: 'Standard Title Here',
            ),
          ),
        ),
      ),
    );

    expect(find.text('Standard Title Here'), findsOneWidget);
  });

  testWidgets('LoadingDialog renders properly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: LoadingDialog(
            config: DialogConfig(title: 'Loading Engine', isDismissible: false),
          ),
        ),
      ),
    );

    expect(find.text('Loading Engine'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
