import 'package:flutter_test/flutter_test.dart';
import 'package:miga_de_sol_backup/main.dart';

void main() {
  testWidgets('shows the Miga de Sol welcome screen', (tester) async {
    await tester.pumpWidget(const MigaDeSolApp());
    expect(find.text('Miga de Sol'), findsOneWidget);
    expect(find.text('Permitir acceso a fotos'), findsOneWidget);
  });
}
