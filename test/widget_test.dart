import 'package:flutter_test/flutter_test.dart';
import 'package:vydora/app/vydora_app.dart';
import 'package:vydora/features/photos/presentation/screens/photos_screen.dart';

void main() {
  testWidgets('VYDORA launches and displays the Photos screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const VydoraApp());

    expect(find.byType(PhotosScreen), findsOneWidget);
  });
}
