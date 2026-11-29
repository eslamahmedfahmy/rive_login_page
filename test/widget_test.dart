import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rive_login_page/home_page.dart';
import 'package:rive_login_page/login_page.dart';
import 'package:rive_login_page/main.dart';

TextField _field(WidgetTester tester, String hint) => tester.widget<TextField>(
      find.byWidgetPredicate(
          (w) => w is TextField && w.decoration?.hintText == hint),
    );

void main() {
  testWidgets('app starts on the login page', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('password is hidden by default and the eye toggles it',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(_field(tester, 'Password').obscureText, isTrue);

    await tester.tap(find.byIcon(Icons.visibility));
    await tester.pump();
    expect(_field(tester, 'Password').obscureText, isFalse);
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off));
    await tester.pump();
    expect(_field(tester, 'Password').obscureText, isTrue);
  });

  testWidgets('login with empty fields stays on the page', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Login'));
    await tester.pump(const Duration(seconds: 4));
    expect(find.byType(HomePage), findsNothing);
    expect(find.byType(LoginPage), findsOneWidget);
  });

  testWidgets('login with filled fields opens the home page after a delay',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'a@b.com');
    await tester.enterText(
        find.widgetWithText(TextField, 'Password'), 'secret');
    await tester.tap(find.text('Login'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(HomePage), findsNothing);
    await tester.pumpAndSettle(const Duration(seconds: 4));
    expect(find.text('Home Page'), findsOneWidget);
  });

  testWidgets('leaving the page before the delay does not crash',
      (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.widgetWithText(TextField, 'Email'), 'a@b.com');
    await tester.enterText(
        find.widgetWithText(TextField, 'Password'), 'secret');
    await tester.tap(find.text('Login'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 4));
    expect(tester.takeException(), isNull);
  });
}
