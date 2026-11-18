// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/providers/core_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/async_states.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import 'profile_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final auth = ref.watch(authProvider);
    final user = auth.user;
    final connectivity = ref.watch(isOnlineProvider);
    final patientProfile = ref.watch(patientProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: <Widget>[
          if (connectivity.value == false) ...<Widget>[
            OfflineBanner(message: l10n.offlineMessage),
            const SizedBox(height: AppSpacing.lg),
          ],
          _ProfileHeader(
            name: user?.name.trim() ?? '',
            email: user?.email.trim() ?? '',
            fallback: l10n.appName,
          ),
          const SizedBox(height: AppSpacing.xl),
          _InfoCard(
            title: l10n.profileAccount,
            rows: <_InfoRow>[
              _InfoRow(Icons.person_outline_rounded, l10n.fullName, user?.name),
              _InfoRow(Icons.alternate_email_rounded, l10n.email, user?.email),
              _InfoRow(Icons.phone_outlined, l10n.phone, user?.phone),
            ],
            empty: l10n.noData,
          ),
          const SizedBox(height: AppSpacing.lg),
          patientProfile.when(
            loading: () => const LoadingView(height: 96),
            error: (Object error, StackTrace _) => ErrorView(
              message: _localizedError(error, l10n),
              onRetry: () => ref.invalidate(patientProfileProvider),
              retryLabel: l10n.retry,
            ),
            data: (profile) => _InfoCard(
              title: l10n.profilePatient,
              rows: <_InfoRow>[
                _InfoRow(Icons.home_outlined, l10n.address, profile.address),
                _InfoRow(
                  Icons.location_city_outlined,
                  l10n.city,
                  profile.city,
                ),
                _InfoRow(Icons.map_outlined, l10n.governorate, profile.governorate),
                _InfoRow(
                  Icons.contact_emergency_outlined,
                  l10n.profileEmergencyName,
                  profile.emergencyContactName,
                ),
                _InfoRow(
                  Icons.call_outlined,
                  l10n.profileEmergencyPhone,
                  profile.emergencyContactPhone,
                ),
              ],
              empty: l10n.noData,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: <Widget>[
                _LinkTile(
                  icon: Icons.person_pin_outlined,
                  label: l10n.profileEdit,
                  onTap: () => context.go('/patient-profile'),
                ),
                _LinkTile(
                  icon: Icons.child_care_rounded,
                  label: l10n.newbornTitle,
                  onTap: () => context.go('/newborns'),
                ),
                _LinkTile(
                  icon: Icons.settings_outlined,
                  label: l10n.settings,
                  onTap: () => context.go('/settings'),
                ),
                _LinkTile(
                  icon: Icons.notifications_none_rounded,
                  label: l10n.notificationsTitle,
                  onTap: () => context.go('/notifications'),
                ),
                _LinkTile(
                  icon: Icons.privacy_tip_outlined,
                  label: l10n.privacyPolicy,
                  onTap: () => context.go('/legal/privacy'),
                ),
                _LinkTile(
                  icon: Icons.description_outlined,
                  label: l10n.termsOfService,
                  onTap: () => context.go('/legal/terms'),
                ),
                _LinkTile(
                  icon: Icons.lock_outline_rounded,
                  label: l10n.changePassword,
                  onTap: () => context.go('/settings/password'),
                ),
                _LinkTile(
                  icon: Icons.logout_rounded,
                  label: l10n.profileSignOut,
                  destructive: true,
                  onTap: () => _confirmSignOut(context, ref, l10n),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _confirmSignOut(
  BuildContext context,
  WidgetRef ref,
  AppLocalizations l10n,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.logoutConfirm),
      content: Text(l10n.logoutConfirmBody),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          style: TextButton.styleFrom(minimumSize: const Size(0, 48)),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
          child: Text(l10n.confirm),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;
  await ref.read(authProvider.notifier).signOut();
}

String _localizedError(Object error, AppLocalizations l10n) {
  if (error is! ApiFailure) return l10n.errorGeneric;
  if (error.fieldErrors.isNotEmpty) return l10n.errorValidation;

  return switch (error.kind) {
    FailureKind.network => l10n.offlineMessage,
    FailureKind.timeout => l10n.errorTimeout,
    FailureKind.unauthorized => l10n.errorUnauthorized,
    FailureKind.forbidden => l10n.errorForbidden,
    FailureKind.notFound => l10n.errorNotFound,
    FailureKind.conflict => l10n.errorConflict,
    FailureKind.validation => l10n.errorValidation,
    FailureKind.rateLimited => l10n.errorTooManyRequests,
    FailureKind.server => l10n.errorServer,
    FailureKind.cancelled => l10n.errorGeneric,
    FailureKind.unknown => l10n.errorGeneric,
  };
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.name,
    required this.email,
    required this.fallback,
  });

  final String name;
  final String email;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayName = name.isEmpty ? fallback : name;
    final initial = name.isEmpty
        ? '?'
        : String.fromCharCode(name.runes.first).toUpperCase();

    return Column(
      children: <Widget>[
        CircleAvatar(
          radius: 40,
          backgroundColor: AppColors.primarySoft,
          child: Text(
            initial,
            style: theme.textTheme.headlineMedium?.copyWith(
              color: AppColors.primaryDeep,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          displayName,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),
        if (email.isNotEmpty) ...<Widget>[
          const SizedBox(height: AppSpacing.xs),
          Text(
            email,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _InfoRow {
  const _InfoRow(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String? value;
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.rows,
    required this.empty,
  });

  final String title;
  final List<_InfoRow> rows;
  final String empty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: AppSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            ...rows.map(
              (row) => Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(row.icon, size: 20, color: theme.colorScheme.primary),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(row.label, style: theme.textTheme.bodySmall),
                          const SizedBox(height: 2),
                          Text(
                            (row.value == null || row.value!.trim().isEmpty)
                                ? empty
                                : row.value!.trim(),
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkTile extends StatelessWidget {
  const _LinkTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.destructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = destructive
        ? theme.colorScheme.error
        : theme.colorScheme.onSurfaceVariant;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return ListTile(
      minTileHeight: 48,
      leading: Icon(icon, color: color),
      title: Text(
        label,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: destructive ? theme.colorScheme.error : null,
        ),
      ),
      trailing: Icon(
        rtl ? Icons.chevron_left : Icons.chevron_right,
        size: 20,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }
}
