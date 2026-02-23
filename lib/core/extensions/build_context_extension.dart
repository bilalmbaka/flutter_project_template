import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/l10n/app_localizations.dart';

extension LocalizedBuildContext on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this);
}
