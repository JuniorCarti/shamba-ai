import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/localization/app_localizations.dart';

class AppScaffold extends ConsumerWidget {
  const AppScaffold({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context);
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: ScaffoldMessenger(
        child: Builder(
          builder: (ctx) => Scaffold(
            appBar: AppBar(
              title: Text(localizations.appTitle),
            ),
            body: child,
          ),
        ),
      ),
    );
  }
}
