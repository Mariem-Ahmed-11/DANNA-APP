// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/booking.dart';
import '../../../core/models/hospital.dart';
import '../../../core/models/newborn.dart';
import '../../../core/network/api_failure.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_fields.dart';
import '../../../core/widgets/async_states.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../hospitals/presentation/hospitals_providers.dart';
import '../../newborns/presentation/newborns_providers.dart';
import 'bookings_providers.dart';

/// Creates a new incubator booking request.
class BookingFormPage extends ConsumerStatefulWidget {
  const BookingFormPage({super.key});

  @override
  ConsumerState<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends ConsumerState<BookingFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _quantityController;
  late final TextEditingController _startDateController;
  late final TextEditingController _endDateController;
  late final TextEditingController _guardianNameController;
  late final TextEditingController _guardianPhoneController;
  late final TextEditingController _relationshipController;
  late final TextEditingController _medicalController;
  late final TextEditingController _careController;
  late final TextEditingController _locationController;

  int? _newbornId;
  int? _unitId;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    final user = ref.read(authProvider).user;
    _quantityController = TextEditingController(text: '1');
    _startDateController = TextEditingController();
    _endDateController = TextEditingController();
    _guardianNameController = TextEditingController(text: user?.name ?? '');
    _guardianPhoneController = TextEditingController(text: user?.phone ?? '');
    _relationshipController = TextEditingController();
    _medicalController = TextEditingController();
    _careController = TextEditingController();
    _locationController = TextEditingController();
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    _guardianNameController.dispose();
    _guardianPhoneController.dispose();
    _relationshipController.dispose();
    _medicalController.dispose();
    _careController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submit({
    required int hospitalId,
    required int newbornId,
    required IncubatorUnit? unit,
    required AppLocalizations l10n,
  }) async {
    if (_formKey.currentState?.validate() != true) return;
    if (unit == null) {
      _showMessage(l10n.bookingNoCapacity);
      return;
    }

    setState(() => _submitting = true);
    try {
      final request = BookingCreateRequest(
        incubatorUnitId: unit.id,
        hospitalId: hospitalId,
        newbornId: newbornId,
        requestedStartDate: _startDate,
        requestedEndDate: _endDate,
        requestedQuantity: int.tryParse(_quantityController.text.trim()) ?? 1,
        guardianName: _guardianNameController.text.trim(),
        guardianPhone: _guardianPhoneController.text.trim(),
        guardianRelationship: _relationshipController.text.trim(),
        medicalInformation: _medicalController.text.trim(),
        requiredCareDetails: _careController.text.trim(),
        currentLocation: _locationController.text.trim(),
      );
      final body = request.toJson()
        ..removeWhere(
          (key, value) => value == null || (value is String && value.isEmpty),
        );
      await ref.read(bookingsRepositoryProvider).create(body);
      if (!mounted) return;
      ref.invalidate(bookingsProvider);
      _showMessage(l10n.bookingCreated);
      context.go('/bookings');
    } on ApiFailure catch (failure) {
      if (!mounted) return;
      if (failure.kind == FailureKind.conflict || failure.statusCode == 409) {
        _showMessage(l10n.bookingCapacityError);
      } else {
        _showMessage(bookingErrorMessage(failure, l10n));
      }
    } on Object catch (error) {
      _showMessage(bookingErrorMessage(error, l10n));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final params = GoRouterState.of(context).uri.queryParameters;
    final hospitalId = int.tryParse(params['hospitalId'] ?? '') ?? 0;
    final queryUnitId = int.tryParse(params['unitId'] ?? '');
    final newbornsAsync = ref.watch(newbornsProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.bookingNew)),
      body: SafeArea(
        child: hospitalId <= 0
            ? _MissingHospital(l10n: l10n)
            : ref
                  .watch(hospitalDetailProvider(hospitalId))
                  .when(
                    loading: () => LoadingView(message: l10n.loading),
                    error: (error, _) => ErrorView(
                      message: bookingErrorMessage(error, l10n),
                      retryLabel: l10n.retry,
                      onRetry: () =>
                          ref.invalidate(hospitalDetailProvider(hospitalId)),
                    ),
                    data: (hospital) => newbornsAsync.when(
                      loading: () => LoadingView(message: l10n.loading),
                      error: (error, _) => ErrorView(
                        message: bookingErrorMessage(error, l10n),
                        retryLabel: l10n.retry,
                        onRetry: () => ref.invalidate(newbornsProvider),
                      ),
                      data: (newborns) {
                        if (newborns.isEmpty) return _NoNewborns(l10n: l10n);
                        return _form(
                          hospital: hospital,
                          newborns: newborns,
                          queryUnitId: queryUnitId,
                          l10n: l10n,
                        );
                      },
                    ),
                  ),
      ),
    );
  }

  Widget _form({
    required HospitalSummary hospital,
    required List<Newborn> newborns,
    required int? queryUnitId,
    required AppLocalizations l10n,
  }) {
    final theme = Theme.of(context);
    final units = hospital.incubatorUnits;
    final wantedUnitId = _unitId ?? queryUnitId;

    IncubatorUnit? selectedUnit;
    for (final unit in units) {
      if (unit.id == wantedUnitId) {
        selectedUnit = unit;
        break;
      }
    }
    if (selectedUnit == null && units.length == 1) selectedUnit = units.single;
    if (selectedUnit == null) {
      for (final unit in units) {
        if (unit.availableCapacity > 0) {
          selectedUnit = unit;
          break;
        }
      }
    }
    selectedUnit ??= units.isEmpty ? null : units.first;

    final capacity = selectedUnit?.availableCapacity ?? 0;
    final selectedNewbornId =
        _newbornId ?? (newborns.length == 1 ? newborns.single.id : null);
    final now = DateTime.now();
    final firstDate = DateTime(now.year, now.month, now.day);
    final lastDate = DateTime(now.year + 2, now.month, now.day);

    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: ListView(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        children: <Widget>[
          Text(
            hospital.name,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionLabel(text: l10n.bookingDetail),
          AppDropdown<int>(
            label: l10n.bookingNewborn,
            prefixIcon: const Icon(Icons.child_care_outlined),
            value: selectedNewbornId,
            items: <DropdownMenuItem<int>>[
              for (final newborn in newborns)
                DropdownMenuItem<int>(
                  value: newborn.id,
                  child: Text(
                    newborn.fullName.isNotEmpty
                        ? newborn.fullName
                        : l10n.bookingNewborn,
                  ),
                ),
            ],
            onChanged: (value) => setState(() => _newbornId = value),
            validator: (value) => value == null ? l10n.errorValidation : null,
          ),
          if (units.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.md),
            AppDropdown<int>(
              label: l10n.bookingSelectUnit,
              prefixIcon: const Icon(Icons.meeting_room_outlined),
              value: selectedUnit?.id,
              items: <DropdownMenuItem<int>>[
                for (final unit in units)
                  DropdownMenuItem<int>(
                    value: unit.id,
                    child: Text(
                      unit.name.isNotEmpty ? unit.name : l10n.bookingUnit,
                    ),
                  ),
              ],
              onChanged: (value) => setState(() => _unitId = value),
            ),
          ],
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: l10n.bookingQuantity,
            controller: _quantityController,
            prefixIcon: Icons.numbers_outlined,
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
            ],
            validator: (value) {
              final quantity = int.tryParse(value?.trim() ?? '');
              if (quantity == null || quantity < 1) {
                return l10n.errorValidation;
              }
              if (capacity <= 0) return l10n.bookingNoCapacity;
              if (quantity > capacity) return l10n.bookingCapacityError;
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),
          AppDateField(
            label: l10n.bookingStartDate,
            controller: _startDateController,
            firstDate: firstDate,
            lastDate: lastDate,
            onPicked: (date) => setState(() => _startDate = date),
          ),
          const SizedBox(height: AppSpacing.md),
          AppDateField(
            label: l10n.bookingEndDate,
            controller: _endDateController,
            firstDate: firstDate,
            lastDate: lastDate,
            onPicked: (date) => setState(() => _endDate = date),
            validator: (_) {
              final start = _startDate;
              final end = _endDate;
              if (start != null && end != null && end.isBefore(start)) {
                return l10n.errorValidation;
              }
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionLabel(text: l10n.bookingGuardianName),
          AppTextField(
            label: l10n.bookingGuardianName,
            controller: _guardianNameController,
            prefixIcon: Icons.person_outline,
            capitalization: TextCapitalization.words,
            validator: (value) => value == null || value.trim().isEmpty
                ? l10n.errorValidation
                : null,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: l10n.bookingGuardianPhone,
            controller: _guardianPhoneController,
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            validator: (value) => value == null || value.trim().isEmpty
                ? l10n.errorValidation
                : null,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: l10n.bookingRelationship,
            controller: _relationshipController,
            prefixIcon: Icons.family_restroom_outlined,
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionLabel(text: l10n.bookingMedicalInfo),
          AppTextField(
            label: l10n.bookingMedicalInfo,
            controller: _medicalController,
            maxLines: 3,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: l10n.bookingCareDetails,
            controller: _careController,
            maxLines: 3,
          ),
          const SizedBox(height: AppSpacing.md),
          AppTextField(
            label: l10n.bookingCurrentLocation,
            controller: _locationController,
            maxLines: 2,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(
                Icons.info_outline,
                size: 18,
                color: theme.colorScheme.primary,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: AppSpacing.xs,
                  ),
                  child: Text(
                    l10n.bookingValidUntil,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: l10n.bookingSubmit,
            width: double.infinity,
            loading: _submitting,
            onPressed: () => _submit(
              hospitalId: hospital.id,
              newbornId: selectedNewbornId ?? 0,
              unit: selectedUnit,
              l10n: l10n,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.md),
      child: Text(
        text,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _MissingHospital extends StatelessWidget {
  const _MissingHospital({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return EmptyView(
      icon: Icons.local_hospital_outlined,
      title: l10n.bookingSelectHospital,
      message: l10n.homeSearchHint,
      action: PrimaryButton(
        label: l10n.search,
        icon: Icons.search_rounded,
        onPressed: () => context.go('/search'),
      ),
    );
  }
}

class _NoNewborns extends StatelessWidget {
  const _NoNewborns({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return EmptyView(
      icon: Icons.child_care_outlined,
      title: l10n.bookingNoNewborns,
      message: l10n.newbornNoNewbornsBody,
      action: PrimaryButton(
        label: l10n.bookingAddNewborn,
        icon: Icons.add_rounded,
        onPressed: () => context.go('/newborn/new'),
      ),
    );
  }
}
