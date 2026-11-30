import 'package:flutter_test/flutter_test.dart';
import 'package:aplicativo1/main.dart';

void main() {
  testWidgets('Verificar que la aplicación inicia',
      (WidgetTester tester) async {

    await tester.pumpWidget(const MainApp());

    expect(find.byType(MainApp), findsOneWidget);
  });
}