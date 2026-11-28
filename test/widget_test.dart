import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/app/config/app_constants.dart';
import 'package:vydora/app/vydora_app.dart';
import 'package:vydora/features/splash/presentation/screens/splash_screen.dart';

void main() {
  testWidgets('VYDORA launches and displays the splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VydoraApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text(AppConstants.splashStatus), findsOneWidget);
  });
}
