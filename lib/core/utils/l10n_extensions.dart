import 'package:flutter/widgets.dart';
import 'package:mind_sprint/generated/l10n.dart';

extension AppLocalizationsX on BuildContext {
  S get l10n => S.of(this);
}