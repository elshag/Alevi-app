import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';

extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n {
    final localizations = AppLocalizations.of(this);
    if (localizations == null) {
      throw FlutterError(
        'AppLocalizations not found. Make sure your app is wrapped with MaterialApp that has localizationsDelegates configured.',
      );
    }
    return localizations;
  }
}

