import 'package:flutter_test/flutter_test.dart';
import 'package:psi/main.dart';

void main() {
  testWidgets('Mostra o titulo ESHM no ecrã principal', (WidgetTester tester) async {
    await tester.pumpWidget(const EshmApp());

    expect(find.text('ESHM'), findsWidgets);
  });
}
