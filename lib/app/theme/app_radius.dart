import 'package:material_ui/material_ui.dart';

abstract final class AppRadius {
  const AppRadius._();

  // --- Raw values ---
  static const double xsmValue = 5;
  static const double smValue = 8;
  static const double mdValue = 12;
  static const double lgValue = 16;
  static const double xlValue = 20;
  static const double fullValue = 999;

  // --- BorderRadius ---

  static const BorderRadius xsm = BorderRadius.all(Radius.circular(xsmValue));
  static const BorderRadius sm = BorderRadius.all(Radius.circular(smValue));
  static const BorderRadius md = BorderRadius.all(Radius.circular(mdValue));
  static const BorderRadius lg = BorderRadius.all(Radius.circular(lgValue));
  static const BorderRadius xl = BorderRadius.all(Radius.circular(xlValue));
  static const BorderRadius full = BorderRadius.all(Radius.circular(fullValue));
}
