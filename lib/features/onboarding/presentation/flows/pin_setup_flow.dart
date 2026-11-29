import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/onboarding/presentation/cubit/pin/pin_cubit.dart';
import 'package:vydora/features/onboarding/presentation/screens/pin_setup_screen.dart';

class PinSetupFlow extends StatelessWidget {
  const PinSetupFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PinCubit(),
      child: Navigator(
        onGenerateRoute: (settings) {
          return MaterialPageRoute<void>(
            builder: (_) => const PinSetupScreen(),
          );
        },
      ),
    );
  }
}
