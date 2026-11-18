// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Displays the privacy policy or the terms of service.
///
/// [kind] is either `privacy` or `terms`; anything else falls back to terms.
class LegalPage extends ConsumerWidget {
  const LegalPage({super.key, required this.kind});

  final String kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isPrivacy = kind == 'privacy';
    final title = isPrivacy ? l10n.privacyTitle : l10n.termsTitle;
    final body = isPrivacy ? l10n.privacyBody : l10n.termsBody;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.screenPadding,
          child: Text(
            body,
            style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
        ),
      ),
    );
  }
}
