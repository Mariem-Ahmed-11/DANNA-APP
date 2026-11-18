import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:danna_app/core/models/hospital.dart';
import 'package:danna_app/core/theme/app_colors.dart';
import 'package:danna_app/core/theme/app_spacing.dart';
import 'package:danna_app/core/widgets/app_buttons.dart';
import 'package:danna_app/core/widgets/async_states.dart';
import 'package:danna_app/l10n/generated/app_localizations.dart';

import 'hospitals_providers.dart';

/// Full hospital profile: overview, contact information, services and units.
class HospitalDetailPage extends ConsumerWidget {
  const HospitalDetailPage({super.key, required this.hospitalId});

  final int hospitalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(hospitalDetailProvider(hospitalId));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.hospitalDetails)),
      body: detail.when(
        loading: () => LoadingView(message: l10n.loading),
        error: (_, _) => ErrorView(
          message: l10n.errorGeneric,
          retryLabel: l10n.retry,
          onRetry: () => unawaited(
                ref.read(hospitalDetailProvider(hospitalId).notifier).refresh(),
              ),
        ),
        data: (hospital) => _HospitalDetailBody(hospital: hospital),
      ),
    );
  }
}

class _HospitalDetailBody extends StatelessWidget {
  const _HospitalDetailBody({required this.hospital});

  final HospitalSummary hospital;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final units = hospital.incubatorUnits;
    final description = hospital.overview.isNotEmpty
        ? hospital.overview
        : hospital.shortDescription.isNotEmpty
            ? hospital.shortDescription
            : l10n.hospitalNoDescription;

    return Column(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _HeroImage(url: hospital.primaryImageUrl),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.xl,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _Heading(hospital: hospital),
                    const SizedBox(height: AppSpacing.lg),
                    _Section(
                      title: l10n.hospitalOverview,
                      child: _OverviewCard(text: description),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _Section(
                      title: l10n.hospitalContact,
                      child: _ContactCard(hospital: hospital),
                    ),
                    if (hospital.medicalServices.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.lg),
                      _Section(
                        title: l10n.hospitalServices,
                        child: _ServicesSection(
                          services: hospital.medicalServices,
                        ),
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    _Section(
                      title: l10n.hospitalUnits,
                      child: _UnitsSection(
                        units: units,
                        hospitalId: hospital.id,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const _AvailabilityNote(),
                  ]),
                ),
              ),
            ],
          ),
        ),
        if (units.length <= 1)
          _BottomCta(
            hospitalId: hospital.id,
            unitId: units.isEmpty ? 0 : units.single.id,
          ),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.hospital});

  final HospitalSummary hospital;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hospital.name,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        _InfoLine(
          icon: Icons.place_outlined,
          text: l10n.hospitalCityGovernorate(
            hospital.city,
            hospital.governorate,
          ),
        ),
        if (hospital.address.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          _InfoLine(icon: Icons.location_on_outlined, text: hospital.address),
        ],
        const SizedBox(height: AppSpacing.md),
        _AvailabilityChip(count: hospital.availableCapacity),
      ],
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: theme.colorScheme.primary),
        const SizedBox(width: AppSpacing.xs),
        Expanded(
          child: Text(text, style: theme.textTheme.bodyMedium),
        ),
      ],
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
      labelPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      backgroundColor: background,
      side: BorderSide(color: color.withValues(alpha: 0.35)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      label: Text(
        l10n.hospitalAvailableBeds(count),
        style: theme.textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        child,
      ],
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.hospital});

  final HospitalSummary hospital;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Column(
          children: [
            if (hospital.phone.isNotEmpty)
              _ContactRow(
                icon: Icons.call_outlined,
                label: l10n.hospitalCall,
                value: hospital.phone,
                onTap: () async {
                  await _launchLink(context, hospital.phone, scheme: 'tel');
                },
              ),
            if (hospital.contactEmail.isNotEmpty)
              _ContactRow(
                icon: Icons.mail_outline,
                label: l10n.email,
                value: hospital.contactEmail,
                onTap: () async {
                  await _launchLink(
                    context,
                    hospital.contactEmail,
                    scheme: 'mailto',
                  );
                },
              ),
            if (hospital.websiteUrl.isNotEmpty)
              _ContactRow(
                icon: Icons.language_outlined,
                label: l10n.hospitalWebsite,
                value: hospital.websiteUrl,
                onTap: () async {
                  await _launchLink(context, hospital.websiteUrl);
                },
              ),
            if (hospital.workingHours.isNotEmpty)
              _ContactRow(
                icon: Icons.schedule_outlined,
                label: l10n.hospitalWorkingHours,
                value: hospital.workingHours,
              ),
            if (hospital.locationUrl.isNotEmpty)
              _ContactRow(
                icon: Icons.map_outlined,
                label: l10n.hospitalOpenMap,
                value: hospital.address.isNotEmpty
                    ? hospital.address
                    : l10n.hospitalOpenMap,
                onTap: () async {
                  await _launchLink(context, hospital.locationUrl);
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final content = Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 2),
                Text(value, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              Icons.open_in_new_rounded,
              size: 16,
              color: theme.colorScheme.onSurfaceVariant,
            ),
        ],
      ),
    );

    if (onTap == null) return content;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      child: content,
    );
  }
}

class _ServicesSection extends StatelessWidget {
  const _ServicesSection({required this.services});

  final List<MedicalService> services;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          for (var i = 0; i < services.length; i++) ...[
            _ServiceTile(service: services[i]),
            if (i != services.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  const _ServiceTile({required this.service});

  final MedicalService service;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.medical_services_outlined,
            size: 20,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (service.category.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    service.category,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
                if (service.shortDescription.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    service.shortDescription,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
                if (service.operatingHours.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(service.operatingHours, style: theme.textTheme.bodySmall),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UnitsSection extends StatelessWidget {
  const _UnitsSection({required this.units, required this.hospitalId});

  final List<IncubatorUnit> units;
  final int hospitalId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (units.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Text(
            l10n.hospitalNoUnits,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      );
    }

    final showPerUnitCta = units.length > 1;
    return Column(
      children: [
        for (var i = 0; i < units.length; i++) ...[
          _UnitCard(
            unit: units[i],
            hospitalId: hospitalId,
            showBookingButton: showPerUnitCta,
          ),
          if (i != units.length - 1) const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}

class _UnitCard extends StatelessWidget {
  const _UnitCard({
    required this.unit,
    required this.hospitalId,
    required this.showBookingButton,
  });

  final IncubatorUnit unit;
  final int hospitalId;
  final bool showBookingButton;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final updated = unit.availabilityUpdatedAt;
    final price = unit.price > 0
        ? '${l10n.hospitalPrice}: '
            '${_formatPrice(unit.price, l10n.localeName)}'
        : l10n.hospitalPriceUnavailable;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    unit.name.isEmpty ? l10n.hospitalUnits : unit.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                _AvailabilityChip(count: unit.availableCapacity),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.hospitalTotalBeds(unit.totalCapacity),
              style: theme.textTheme.bodySmall,
            ),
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
                    price,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            if (updated != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.hospitalUpdated(
                  DateFormat.yMMMd(l10n.localeName)
                      .add_Hm()
                      .format(updated.toLocal()),
                ),
                style: theme.textTheme.bodySmall,
              ),
            ],
            if (unit.images.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              _UnitImages(images: unit.images),
            ],
            if (showBookingButton) ...[
              const SizedBox(height: AppSpacing.md),
              PrimaryButton(
                label: l10n.bookingNew,
                width: double.infinity,
                onPressed: () => context.go(
                  '/booking/new?hospitalId=$hospitalId&unitId=${unit.id}',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _UnitImages extends StatelessWidget {
  const _UnitImages({required this.images});

  final List<UnitImage> images;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final urls = images
        .map((image) => image.url)
        .where((url) => url.isNotEmpty)
        .toList(growable: false);
    if (urls.isEmpty) return const SizedBox.shrink();

    final placeholder = Container(
      width: 120,
      height: 88,
      color: theme.colorScheme.surfaceContainerHighest,
    );

    return SizedBox(
      height: 88,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        itemCount: urls.length,
        separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) => ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          child: CachedNetworkImage(
            imageUrl: urls[index],
            width: 120,
            height: 88,
            fit: BoxFit.cover,
            memCacheWidth: 240,
            imageBuilder: (context, imageProvider) => Image(
              image: imageProvider,
              width: 120,
              height: 88,
              fit: BoxFit.cover,
            ),
            placeholder: (context, url) => placeholder,
            errorWidget: (context, url, error) => Center(
              child: Icon(
                Icons.broken_image_outlined,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  const _HeroImage({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fallback = Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [theme.colorScheme.primary, theme.colorScheme.secondary],
        ),
      ),
      child: Center(
        child: Icon(
          Icons.local_hospital_rounded,
          size: 72,
          color: theme.colorScheme.onPrimary.withValues(alpha: 0.9),
        ),
      ),
    );

    final imageUrl = url;
    if (imageUrl == null || imageUrl.isEmpty) return fallback;

    return SizedBox(
      height: 220,
      width: double.infinity,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        memCacheWidth: 1200,
        imageBuilder: (context, imageProvider) => Image(
          image: imageProvider,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
        placeholder: (context, url) => fallback,
        errorWidget: (context, url, error) => fallback,
      ),
    );
  }
}

class _AvailabilityNote extends StatelessWidget {
  const _AvailabilityNote();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                l10n.hospitalAvailabilityNote,
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomCta extends StatelessWidget {
  const _BottomCta({required this.hospitalId, required this.unitId});

  final int hospitalId;
  final int unitId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.md,
          ),
          child: PrimaryButton(
            label: l10n.bookingNew,
            width: double.infinity,
            onPressed: () => context.go(
              '/booking/new?hospitalId=$hospitalId&unitId=$unitId',
            ),
          ),
        ),
      ),
    );
  }
}

String _formatPrice(double value, String locale) =>
    NumberFormat.currency(locale: locale, name: 'EGP').format(value);

Uri? _buildLinkUri(String rawUrl, String? scheme) {
  final value = rawUrl.trim();
  if (value.isEmpty) return null;
  switch (scheme) {
    case 'tel':
      return Uri.parse('tel:${value.replaceAll(RegExp(r'\s+'), '')}');
    case 'mailto':
      return Uri.parse('mailto:$value');
    default:
      return Uri.tryParse(
        value.contains('://') ? value : 'https://$value',
      );
  }
}

Future<void> _launchLink(
  BuildContext context,
  String rawUrl, {
  String? scheme,
}) async {
  final uri = _buildLinkUri(rawUrl, scheme);
  var launched = false;
  if (uri != null) {
    try {
      launched = await canLaunchUrl(uri) &&
          await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }
  }

  if (!context.mounted) return;
  if (!launched) {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.errorGeneric)));
  }
}
