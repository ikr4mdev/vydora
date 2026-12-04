import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/app/vydora_app.dart';
import 'package:vydora/features/home/presentation/screens/home_screen.dart';

void main() {
  testWidgets('VYDORA launches and displays the Home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VydoraApp());

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
