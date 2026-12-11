import 'package:material_ui/material_ui.dart';
import 'package:vydora/core/widgets/app_divider.dart';
import 'package:vydora/features/browser/presentation/widgets/browser_home/browser_home_content.dart';
import 'package:vydora/features/browser/presentation/widgets/shared/browser_bottom_toolbar.dart';
import 'package:vydora/features/browser/presentation/widgets/shared/browser_header.dart';

class BrowserScreen extends StatelessWidget {
  const BrowserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const BrowserHeader(),
            AppDivider(),
            Expanded(
              child: PageView(
                children: const [
                  BrowserHomeContent(),
                ],
              ),
            ),
            const BrowserBottomToolbar(),
          ],
        ),
      ),
    );
  }
}
