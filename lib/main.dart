import 'package:material_ui/material_ui.dart';
import 'package:vydora/app/di/injection_container.dart';
import 'package:vydora/app/vydora_app.dart';

void main() {
  setupDependencies();
  runApp(const VydoraApp());
}
