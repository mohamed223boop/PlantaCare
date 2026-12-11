import 'package:flutter_test/flutter_test.dart';
import 'package:plantacare/main.dart';

void main() {
  testWidgets('PlantaCare home page test', (WidgetTester tester) async {
    await tester.pumpWidget(const PlantaCareApp());

    expect(find.text('PlantaCare'), findsOneWidget);
    expect(find.text('WELCOME TO PLANTACARE'), findsOneWidget);
    expect(find.text('Start Diagnosis'), findsOneWidget);
    expect(find.text('Diagnosis History'), findsOneWidget);
  });
}