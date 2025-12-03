import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalizations {
  AppLocalizations(this.locale, this._localizedStrings);

  final Locale locale;
  final Map<String, String> _localizedStrings;

  static const supportedLocales = <Locale>[
    Locale('en'),
    Locale('sw'),
    Locale('ki'),
  ];

  static const supportedLanguageCodes = ['en', 'sw', 'ki'];

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        AppLocalizations(const Locale('en'), const {});
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  String translate(String key) => _localizedStrings[key] ?? key;

  String get appTitle => translate('app_title');
  String get welcomeHeadline => translate('welcome_headline');
  String get ctaGetStarted => translate('cta_get_started');
  String get offlineBanner => translate('offline_banner');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      AppLocalizations.supportedLanguageCodes.contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final fallbackString = await rootBundle.loadString('assets/translations/en.json');
    final fallbackMap = Map<String, dynamic>.from(json.decode(fallbackString) as Map);

    late Map<String, dynamic> localizedMap;
    try {
      final jsonString = await rootBundle.loadString('assets/translations/${locale.languageCode}.json');
      localizedMap = Map<String, dynamic>.from(json.decode(jsonString) as Map);
    } catch (_) {
      localizedMap = fallbackMap;
    }

    final merged = <String, String>{
      ...fallbackMap.map((key, value) => MapEntry(key, value.toString())),
      ...localizedMap.map((key, value) => MapEntry(key, value.toString())),
    };

    return AppLocalizations(locale, merged);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
