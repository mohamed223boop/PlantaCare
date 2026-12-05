import 'package:flutter_test/flutter_test.dart';
import 'package:plantacare/main.dart';

void main() {
  testWidgets('PlantaCare app test', (WidgetTester tester) async {
    await tester.pumpWidget(const PlantaCareApp());

    expect(find.text('PlantaCare'), findsOneWidget);
    expect(find.text('Welcome to PlantaCare'), findsOneWidget);
  });
}