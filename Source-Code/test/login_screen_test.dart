import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rainwater_calculator/screens/login_screen.dart';

void main() {
  testWidgets('LoginScreen renders all key elements', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.text('ReadyBox'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
    expect(
      find.text(
        'Demo: ${LoginScreen.demoEmail} / ${LoginScreen.demoPassword}',
      ),
      findsOneWidget,
    );
  });

  testWidgets('LoginScreen toggles password visibility', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);
  });

  testWidgets('LoginScreen validates empty fields and triggers sign up callback',
      (tester) async {
    var signUpTapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(onSignUpTap: () => signUpTapped = true),
      ),
    );

    await tester.tap(find.text('Sign In'));
    await tester.pump();
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);

    await tester.tap(find.text('Sign Up'));
    await tester.pump();
    expect(signUpTapped, isTrue);
  });

  testWidgets('LoginScreen shows error for wrong credentials', (tester) async {
    var loggedIn = false;
    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(onLoginSuccess: () => loggedIn = true),
      ),
    );

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'wrong@readybox.app',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'wrongpass',
    );
    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(loggedIn, isFalse);
    expect(find.textContaining('Invalid credentials'), findsOneWidget);
  });

  testWidgets('LoginScreen accepts demo credentials and calls onLoginSuccess',
      (tester) async {
    var loggedIn = false;
    await tester.pumpWidget(
      MaterialApp(
        home: LoginScreen(onLoginSuccess: () => loggedIn = true),
      ),
    );

    await tester.enterText(
      find.byType(TextFormField).at(0),
      LoginScreen.demoEmail,
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      LoginScreen.demoPassword,
    );
    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(loggedIn, isTrue);
  });
}
