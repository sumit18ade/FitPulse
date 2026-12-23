
import 'package:flutter_test/flutter_test.dart';
import 'package:fitpulse/main.dart';

void main() {
  testWidgets('FitPulse dashboard loads', (tester) async {
    await tester.pumpWidget(const FitPulseApp());

    expect(find.text('FITPULSE'), findsOneWidget);
    expect(find.text('Workout library'), findsNothing);
  });
}
