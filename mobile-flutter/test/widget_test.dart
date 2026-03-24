import 'package:flutter_test/flutter_test.dart';
import 'package:educarecicla_mobile/main.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const EducaReciclaApp());
  });
}
