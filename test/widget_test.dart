import 'package:flutter_test/flutter_test.dart';

import 'package:s250514/main.dart';

void main() {
  testWidgets('home opens the phone catalogue', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('La technologie\nà portée de main.'), findsOneWidget);
    expect(find.text('Voir le catalogue'), findsOneWidget);

    await tester.ensureVisible(find.text('Voir le catalogue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Voir le catalogue'));
    await tester.pumpAndSettle();

    expect(find.text('Samsung Galaxy S22'), findsOneWidget);
    expect(find.text('Samsung Galaxy A18'), findsOneWidget);
    expect(find.text('6 modèles · Prix indicatifs'), findsOneWidget);
    expect(find.text('250 000 FCFA'), findsOneWidget);
    expect(find.text('150 000 FCFA'), findsOneWidget);

    await tester.ensureVisible(find.text('Samsung Galaxy S22'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Samsung Galaxy S22'));
    await tester.pumpAndSettle();

    expect(find.text('128 Go'), findsOneWidget);
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('SAMSUNG'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('6 modèles · Prix indicatifs'), findsOneWidget);
  });

  testWidgets('about page is available from the app bar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.byTooltip('À propos'));
    await tester.pumpAndSettle();

    expect(find.text('Moribabougou'), findsOneWidget);
    expect(find.text('7 jours sur 7, de 8 h à 18 h'), findsOneWidget);
    expect(find.text('79 90 23 09 · 76 26 54 37'), findsOneWidget);
  });
}
