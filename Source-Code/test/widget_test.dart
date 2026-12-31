import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/app.dart';
import 'package:rainwater_calculator/screens/login_screen.dart';

void main() {
  testWidgets('App starts on LoginScreen and navigates to dashboard on demo login',
      (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    expect(find.text('ReadyBox'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      LoginScreen.demoEmail,
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      LoginScreen.demoPassword,
    );
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
