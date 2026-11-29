import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/localization/localization_provider.dart';
import '../../entry/nav/navigation_provider.dart';
import '../../map/domain/entities/map_request_entity.dart';
import '../../map/presentation/providers/map_provider.dart';
import '../../map/presentation/screens/central_map_screen.dart';

/// Site Manager Map Page.
/// Displays real project locations fetched from `GET /api/v1/mobile/projects`.
/// Always ensures the map displays the all-projects overview when navigated to.
class SiteManagerMapPage extends ConsumerStatefulWidget {
  const SiteManagerMapPage({super.key});

  @override
  ConsumerState<SiteManagerMapPage> createState() => _SiteManagerMapPageState();
}

class _SiteManagerMapPageState extends ConsumerState<SiteManagerMapPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        final currentPurpose = ref.read(mapProvider).request.purpose;
        if (currentPurpose != MapPurpose.multiLocation) {
          ref.read(mapProvider.notifier).resetToOverview();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(appLanguageProvider);

    ref.listen(navigationProvider, (prev, next) {
      if (next == 2 && prev != 2) {
        final currentPurpose = ref.read(mapProvider).request.purpose;
        if (currentPurpose != MapPurpose.multiLocation ||
            ref.read(mapProvider).allLocations.length <= 1) {
          ref.read(mapProvider.notifier).resetToOverview();
        }
      }
    });

    return CentralMapScreen(
      key: const ValueKey('site-manager-central-map'),
      initialRequest: MapRequestEntity.siteManagerOverview(),
    );
  }
}
