import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:tiffin_trail/data/restaurants.dart';
import 'package:tiffin_trail/main.dart';

// Opens the app and waits for the splash screen to finish.
Future<void> openLogin(WidgetTester tester) async {
  // use a phone sized screen
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const TiffinTrailApp());
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
}

Future<void> logIn(WidgetTester tester, String name) async {
  await tester.enterText(find.byKey(const Key('usernameField')), name);
  await tester.enterText(find.byKey(const Key('passwordField')), 'test123');
  await tester.ensureVisible(find.text('Log In'));
  await tester.tap(find.text('Log In'));
  await tester.pumpAndSettle();
}

bool canGoBack(WidgetTester tester) {
  return tester.state<NavigatorState>(find.byType(Navigator)).canPop();
}

void main() {
  testWidgets('splash shows the brand, then opens login', (tester) async {
    await tester.pumpWidget(const TiffinTrailApp());
    expect(find.text('TiffinTrail'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Log In'), findsOneWidget);
    expect(canGoBack(tester), isFalse);
  });

  testWidgets('empty fields show errors and stay on login', (tester) async {
    await openLogin(tester);
    await tester.ensureVisible(find.text('Log In'));
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your username'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    expect(find.text('Sign Out'), findsNothing);
  });

  testWidgets('each field is validated on its own', (tester) async {
    await openLogin(tester);
    // only spaces for the username, a real password
    await logIn(tester, '   ');

    expect(find.text('Please enter your username'), findsOneWidget);
    expect(find.text('Please enter your password'), findsNothing);
  });

  testWidgets('full flow: login, No, then Yes', (tester) async {
    await openLogin(tester);
    await logIn(tester, 'Asha');

    expect(find.text('Hi, Asha!'), findsOneWidget);
    expect(canGoBack(tester), isFalse);
    expect(restaurants.length, greaterThanOrEqualTo(8));

    // No keeps us on Home
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.text('No'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Hi, Asha!'), findsOneWidget);

    // Yes goes to Login and clears the history
    await tester.tap(find.text('Sign Out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Yes'));
    await tester.pumpAndSettle();
    expect(find.text('Log In'), findsOneWidget);
    expect(find.text('Hi, Asha!'), findsNothing);
    expect(canGoBack(tester), isFalse);
    // the new login form starts empty
    expect(find.text('Asha'), findsNothing);
  });

  testWidgets('search, favourites and profile work', (tester) async {
    await openLogin(tester);
    await logIn(tester, 'Asha');

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('searchField')), 'RAMEN');
    await tester.pumpAndSettle();
    expect(find.text('Noodle Lantern'), findsOneWidget);
    expect(find.text('Brick Oven Yard'), findsNothing);

    await tester.tap(find.byTooltip('Add Noodle Lantern to favourites'));
    await tester.pumpAndSettle();
    expect(
      find.byTooltip('Remove Noodle Lantern from favourites'),
      findsOneWidget,
    );

    await tester.enterText(find.byKey(const Key('searchField')), 'zzzz');
    await tester.pumpAndSettle();
    expect(find.text('No restaurants found'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Asha'), findsOneWidget);
    expect(find.text('My favourites (1)'), findsOneWidget);
    expect(find.text('Noodle Lantern'), findsOneWidget);
  });

  testWidgets('no overflow on a small phone with a long name', (tester) async {
    await openLogin(tester);
    tester.view.physicalSize = const Size(320, 568);
    await tester.pumpAndSettle();
    await logIn(tester, 'A very long username that keeps going');
    expect(tester.takeException(), isNull);
  });
}
