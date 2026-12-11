import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:safecell_venezuela/main.dart';
import 'package:safecell_venezuela/screens/splash_screen.dart';

void main() {
  testWidgets('Safecell opens on its splash screen', (tester) async {
    await tester.pumpWidget(const SafecellApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('VENEZUELA'), findsOneWidget);

    // Dispose the animations before advancing the splash navigation timer.
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 3));
    expect(tester.takeException(), isNull);
  });
}
