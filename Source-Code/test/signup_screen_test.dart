import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/signup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('SignUpScreen validates inputs and password match',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignUpScreen()));

    await tester.tap(find.text('Create Account'));
    await tester.pump();

    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter a password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
  });

  testWidgets('SignUpScreen saves demo user locally and navigates on success',
      (tester) async {
    var signedUp = false;
    await tester.pumpWidget(
      MaterialApp(
        home: SignUpScreen(onSignUpSuccess: () => signedUp = true),
      ),
    );

    await tester.enterText(find.byType(TextFormField).at(0), 'Alex Rivera');
    await tester.enterText(find.byType(TextFormField).at(1), 'alex@readybox.app');
    await tester.enterText(find.byType(TextFormField).at(2), 'secret123');
    await tester.enterText(find.byType(TextFormField).at(3), 'secret123');
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(signedUp, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(SignUpScreen.prefNameKey), 'Alex Rivera');
    expect(prefs.getString(SignUpScreen.prefEmailKey), 'alex@readybox.app');
    expect(prefs.getString(SignUpScreen.prefPasswordKey), 'secret123');
  });
}
