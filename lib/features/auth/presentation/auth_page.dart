// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_failure.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/app_fields.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'auth_controller.dart';
import 'locale_controller.dart';

String _messageForFailure(AppLocalizations l10n, ApiFailure failure) =>
    switch (failure.kind) {
      FailureKind.validation => l10n.errorValidation,
      FailureKind.unauthorized => l10n.errorUnauthorized,
      FailureKind.forbidden => l10n.errorForbidden,
      FailureKind.notFound => l10n.errorNotFound,
      FailureKind.conflict => l10n.errorConflict,
      FailureKind.rateLimited => l10n.errorTooManyRequests,
      FailureKind.server => l10n.errorServer,
      FailureKind.network => l10n.offlineMessage,
      FailureKind.timeout => l10n.errorTimeout,
      FailureKind.cancelled || FailureKind.unknown => l10n.errorGeneric,
    };

class AuthPage extends ConsumerStatefulWidget {
  const AuthPage({super.key});

  @override
  ConsumerState<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends ConsumerState<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  bool _registering = false;
  Map<String, String> _serverFieldErrors = const <String, String>{};

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  String? _validateName(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.fullName;
    return null;
  }

  String? _validateEmail(String? value, AppLocalizations l10n) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return l10n.email;
    if (!_emailPattern.hasMatch(text)) return l10n.errorValidation;
    return null;
  }

  String? _validatePhone(String? value, AppLocalizations l10n) {
    if (value == null || value.trim().isEmpty) return l10n.phone;
    return null;
  }

  String? _validatePassword(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) return l10n.password;
    if (value.length < 12) return l10n.passwordMin;
    return null;
  }

  String? _validateConfirm(String? value, AppLocalizations l10n) {
    if (value == null || value.isEmpty) return l10n.confirmPassword;
    if (value != _passwordController.text) return l10n.confirmPassword;
    return null;
  }

  void _switchTab(bool registering) {
    ref.read(authProvider.notifier).clearFailure();
    setState(() {
      _registering = registering;
      _serverFieldErrors = const <String, String>{};
    });
  }

  Widget _fieldError(String key) {
    final message = _serverFieldErrors[key];
    if (message == null || message.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs, left: AppSpacing.sm),
      child: Text(
        message,
        style: TextStyle(
          color: Theme.of(context).colorScheme.error,
          fontSize: 12,
        ),
      ),
    );
  }

  Future<void> _submit(AppLocalizations l10n) async {
    FocusScope.of(context).unfocus();
    setState(() => _serverFieldErrors = const <String, String>{});
    if (!_formKey.currentState!.validate()) return;

    final notifier = ref.read(authProvider.notifier);
    final bool success;
    if (_registering) {
      success = await notifier.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        password: _passwordController.text,
        languageCode: ref.read(localeProvider).languageCode,
      );
    } else {
      success = await notifier.signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }

    if (!mounted) return;
    if (success) {
      final from = GoRouterState.of(context).uri.queryParameters['from'];
      context.go(from == null || from.isEmpty ? '/' : from);
      return;
    }

    final failure = ref.read(authProvider).failure;
    if (failure == null) return;
    setState(
      () => _serverFieldErrors = Map<String, String>.from(failure.fieldErrors),
    );
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(_messageForFailure(l10n, failure))),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final busy = ref.watch(authProvider).busy;
    final rtl = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.xxl,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Align(
                      alignment: rtl
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      child: IconActionButton(
                        icon: Icons.language_rounded,
                        tooltip: l10n.language,
                        onPressed: () =>
                            ref.read(localeProvider.notifier).toggle(),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Icon(
                      Icons.health_and_safety_outlined,
                      size: 56,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      _registering ? l10n.registerTitle : l10n.loginTitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displaySmall,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      l10n.authSubtitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    _SegmentedControl(
                      labels: <String>[l10n.loginTitle, l10n.registerTitle],
                      selectedIndex: _registering ? 1 : 0,
                      onChanged: (index) => _switchTab(index == 1),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    if (_registering) ...[
                      AppTextField(
                        label: l10n.fullName,
                        controller: _nameController,
                        prefixIcon: Icons.person_outline_rounded,
                        capitalization: TextCapitalization.words,
                        validator: (value) => _validateName(value, l10n),
                        enabled: !busy,
                      ),
                      _fieldError('name'),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    AppTextField(
                      label: l10n.email,
                      controller: _emailController,
                      hint: l10n.emailHint,
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: (value) => _validateEmail(value, l10n),
                      enabled: !busy,
                    ),
                    _fieldError('email'),
                    const SizedBox(height: AppSpacing.md),
                    if (_registering) ...[
                      AppTextField(
                        label: l10n.phone,
                        controller: _phoneController,
                        prefixIcon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                        validator: (value) => _validatePhone(value, l10n),
                        enabled: !busy,
                      ),
                      _fieldError('phone'),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    AppTextField(
                      label: l10n.password,
                      controller: _passwordController,
                      prefixIcon: Icons.lock_outline_rounded,
                      obscureText: true,
                      validator: (value) => _validatePassword(value, l10n),
                      enabled: !busy,
                    ),
                    _fieldError('password'),
                    const SizedBox(height: AppSpacing.xs),
                    Text(l10n.passwordMin, style: theme.textTheme.bodySmall),
                    if (_registering) ...[
                      const SizedBox(height: AppSpacing.md),
                      AppTextField(
                        label: l10n.confirmPassword,
                        controller: _confirmController,
                        prefixIcon: Icons.lock_reset_outlined,
                        obscureText: true,
                        validator: (value) => _validateConfirm(value, l10n),
                        enabled: !busy,
                      ),
                      _fieldError('password_confirmation'),
                    ],
                    if (!_registering) ...[
                      Align(
                        alignment: rtl
                            ? Alignment.centerLeft
                            : Alignment.centerRight,
                        child: SizedBox(
                          height: 48,
                          child: TextButton(
                            onPressed: busy
                                ? null
                                : () => context.go('/forgot-password'),
                            child: Text(l10n.forgotPassword),
                          ),
                        ),
                      ),
                    ],
                    if (_registering) ...[
                      FormField<bool>(
                        initialValue: false,
                        validator: (value) =>
                            value == true ? null : l10n.legalAccept,
                        builder: (field) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            CheckboxListTile(
                              value: field.value ?? false,
                              onChanged: busy
                                  ? null
                                  : (value) => field.didChange(value ?? false),
                              title: Text(
                                l10n.legalAccept,
                                style: theme.textTheme.bodySmall,
                              ),
                              controlAffinity: ListTileControlAffinity.leading,
                              contentPadding: EdgeInsets.zero,
                            ),
                            if (field.hasError)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.sm,
                                ),
                                child: Text(
                                  field.errorText ?? '',
                                  style: TextStyle(
                                    color: theme.colorScheme.error,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      Row(
                        children: <Widget>[
                          SizedBox(
                            height: 48,
                            child: TextButton(
                              onPressed: () => context.go('/legal/privacy'),
                              child: Text(l10n.privacyPolicy),
                            ),
                          ),
                          SizedBox(
                            height: 48,
                            child: TextButton(
                              onPressed: () => context.go('/legal/terms'),
                              child: Text(l10n.termsOfService),
                            ),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    PrimaryButton(
                      label: _registering ? l10n.signUp : l10n.signIn,
                      loading: busy,
                      onPressed: busy ? null : () => _submit(l10n),
                    ),
                    if (busy) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        l10n.loading,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Flexible(
                          child: Text(
                            _registering ? l10n.haveAccount : l10n.noAccount,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                        SizedBox(
                          height: 48,
                          child: TextButton(
                            onPressed: busy
                                ? null
                                : () => _switchTab(!_registering),
                            child: Text(
                              _registering ? l10n.signIn : l10n.signUp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SegmentedControl extends StatelessWidget {
  const _SegmentedControl({
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> labels;
  final int selectedIndex;
  final void Function(int index) onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final labelStyle =
        theme.textTheme.labelLarge ??
        const TextStyle(fontSize: 14, fontWeight: FontWeight.w600);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xs),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Row(
        children: List<Widget>.generate(labels.length, (index) {
          final selected = index == selectedIndex;
          return Expanded(
            child: SizedBox(
              height: 48,
              child: Material(
                color: selected
                    ? theme.colorScheme.primary
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                child: InkWell(
                  onTap: () => onChanged(index),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: Center(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: labelStyle.copyWith(
                        color: selected
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                      child: Text(labels[index]),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
