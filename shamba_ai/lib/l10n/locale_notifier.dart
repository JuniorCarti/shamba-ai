import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/localization/app_localizations.dart';

final localeProvider = StateProvider<Locale>((_) => AppLocalizations.supportedLocales.first);
