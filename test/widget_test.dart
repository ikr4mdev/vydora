import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/app/di/injection_container.dart';
import 'package:vydora/app/vydora_app.dart';
import 'package:vydora/features/browser/presentation/flow/browser_flow.dart';

void main() {
  setUp(() async {
    await getIt.reset();
    setupDependencies();
  });

  tearDown(() async {
    await getIt.reset();
  });

  testWidgets('VYDORA launches and displays the Browser flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VydoraApp());

    expect(find.byType(BrowserFlow), findsOneWidget);
  });
}
