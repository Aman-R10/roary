import 'package:flutter_test/flutter_test.dart';
import 'package:roary/app/app.dart';

void main() {
  testWidgets('Roary app displays bottom navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const RoaryApp());

    expect(find.text('Roary Alarms'), findsOneWidget);
    expect(find.text('Stats'), findsOneWidget);
    expect(find.text('Badges'), findsOneWidget);
  });
}
