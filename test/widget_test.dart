import 'package:flutter_test/flutter_test.dart';
import 'package:versehub_new/main.dart';

void main() {
  testWidgets('App starts and shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const VerseHubApp());

    expect(find.text('Welcome to VerseHub'), findsOneWidget);
  });
}
