import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/app/vydora_app.dart';
import 'package:vydora/features/onboarding/presentation/screens/pin_setup_screen.dart';

void main() {
  testWidgets('VYDORA launches and displays the PIN setup screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VydoraApp());

    expect(find.byType(PinSetupScreen), findsOneWidget);
    expect(find.text('Create your PIN'), findsOneWidget);
    expect(find.text('0 / 6 DIGITS'), findsOneWidget);
  });
}
