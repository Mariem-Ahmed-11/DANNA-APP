// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:danna_app/core/theme/app_spacing.dart';
import 'package:danna_app/l10n/generated/app_localizations.dart';

/// Static map preview only. Hospital discovery and booking happen on
/// Home/Search; this screen intentionally performs no data or link lookups.
class MapPage extends ConsumerWidget {
  const MapPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.mapTitle)),
      body: const _StaticMapPreview(),
    );
  }
}

class _StaticMapPreview extends StatefulWidget {
  const _StaticMapPreview();

  @override
  State<_StaticMapPreview> createState() => _StaticMapPreviewState();
}

class _StaticMapPreviewState extends State<_StaticMapPreview> {
  static const CameraPosition _defaultCamera = CameraPosition(
    target: LatLng(30.0444, 31.2357),
    zoom: 6,
  );

  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  Future<void> _resetCamera() async {
    if (!_controller.isCompleted) return;
    final controller = await _controller.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(_defaultCamera),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Stack(
      children: [
        GoogleMap(
          initialCameraPosition: _defaultCamera,
          onMapCreated: (GoogleMapController controller) {
            if (!_controller.isCompleted) _controller.complete(controller);
          },
          mapToolbarEnabled: false,
          zoomControlsEnabled: true,
          myLocationButtonEnabled: false,
          myLocationEnabled: false,
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Align(
              alignment: AlignmentDirectional.topStart,
              child: IgnorePointer(
                child: Card(
                  color: theme.colorScheme.primaryContainer,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    side: BorderSide(
                      color: theme.colorScheme.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              l10n.mapUiOnly,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Align(
              alignment: AlignmentDirectional.bottomEnd,
              child: FloatingActionButton(
                heroTag: 'map-reset-camera',
                tooltip: l10n.mapRefresh,
                onPressed: () async {
                  await _resetCamera();
                },
                child: const Icon(Icons.refresh),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
