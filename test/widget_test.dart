import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_car_installment_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FlutterCarInstallmentApp());
    expect(find.text('คำนวณงวดรถ'), findsOneWidget);
  });
}