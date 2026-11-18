// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';

import 'package:danna_app/core/models/hospital.dart';
import 'package:danna_app/core/theme/app_colors.dart';
import 'package:danna_app/core/theme/app_spacing.dart';
import 'package:danna_app/l10n/generated/app_localizations.dart';

/// A compact, tappable summary of a hospital used in lists and grids.
class HospitalCard extends StatelessWidget {
  const HospitalCard({
    super.key,
    required this.hospital,
    this.onTap,
    this.compact = false,
  });

  final HospitalSummary hospital;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final price = hospital.lowestPrice;
    final semanticsLabel = <String>[
      hospital.name,
      l10n.hospitalCityGovernorate(hospital.city, hospital.governorate),
      l10n.hospitalAvailableBeds(hospital.availableCapacity),
      l10n.hospitalTotalBeds(hospital.totalCapacity),
      if (price != null)
        '${l10n.hospitalPrice}: ${_formatPrice(price, l10n.localeName)}',
    ].join(', ');

    return Semantics(
      label: semanticsLabel,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HospitalLogo(logoUrl: hospital.logoUrl),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hospital.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            l10n.hospitalCityGovernorate(
                              hospital.city,
                              hospital.governorate,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _AvailabilityChip(count: hospital.availableCapacity),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Icon(
                      Icons.bed_outlined,
                      size: 16,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      l10n.hospitalTotalBeds(hospital.totalCapacity),
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                if (price != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Icon(
                        Icons.local_offer_outlined,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          '${l10n.hospitalPrice}: '
                          '${_formatPrice(price, l10n.localeName)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                if (!compact && hospital.shortDescription.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    hospital.shortDescription,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _formatPrice(double value, String locale) =>
      NumberFormat.currency(locale: locale, name: 'EGP').format(value);
}

class _HospitalLogo extends StatelessWidget {
  const _HospitalLogo({required this.logoUrl});

  final String logoUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fallback = Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Icon(
        Icons.local_hospital_outlined,
        size: 28,
        color: theme.colorScheme.primary,
      ),
    );

    if (logoUrl.isEmpty) return fallback;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: CachedNetworkImage(
        imageUrl: logoUrl,
        width: 64,
        height: 64,
        fit: BoxFit.cover,
        memCacheWidth: 192,
        imageBuilder: (context, imageProvider) => Image(
          image: imageProvider,
          width: 64,
          height: 64,
          fit: BoxFit.cover,
        ),
        placeholder: (context, url) => Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        errorWidget: (context, url, error) => fallback,
      ),
    );
  }
}

class _AvailabilityChip extends StatelessWidget {
  const _AvailabilityChip({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final hasBeds = count > 0;
    final color = hasBeds ? AppColors.success : AppColors.warning;
    final background = hasBeds ? AppColors.successSoft : AppColors.warningSoft;

    return Chip(
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      backgroundColor: background,
      side: BorderSide(color: color.withValues(alpha: 0.35)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      label: Text(
        l10n.hospitalAvailableBeds(count),
        style: theme.textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
