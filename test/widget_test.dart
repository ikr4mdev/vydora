import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/app/vydora_app.dart';
import 'package:vydora/features/onboarding/presentation/screens/welcome_screen.dart';

void main() {
  testWidgets('VYDORA launches and displays the welcome screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VydoraApp());

    expect(find.byType(WelcomeScreen), findsOneWidget);
    expect(find.text('Your privacy. Your space.'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}
