import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';

import '../../app/theme/app_colors.dart';
import '../localization/context_extensions.dart';

/// Central helper for verifying GPS hardware service and location permissions.
/// Guides the user through settings/prompts and shows clear explanatory popups
/// if permissions or GPS are denied.
abstract final class LocationPermissionHelper {
  /// Validates both GPS service and permission status.
  /// Returns `true` if location access is ready to use, `false` otherwise.
  static Future<bool> ensureLocationReady(
    BuildContext context, {
    String? actionDescription,
  }) async {
    final isGpsOn = await Geolocator.isLocationServiceEnabled();
    if (!isGpsOn) {
      if (!context.mounted) return false;
      final opened = await _promptEnableGps(context, actionDescription);
      if (!opened) {
        if (context.mounted) {
          await _showDeniedPopup(
            context,
            context.loc.get(
              'common.locationDisabledTitle',
              'Location Service Required',
            ),
            context.loc.get(
              'common.locationDisabledMessage',
              'This action cannot be performed without device location (GPS) enabled.',
            ),
          );
        }
        return false;
      }
      final isGpsNowOn = await Geolocator.isLocationServiceEnabled();
      if (!isGpsNowOn) {
        if (context.mounted) {
          await _showDeniedPopup(
            context,
            context.loc.get(
              'common.locationDisabledTitle',
              'Location Service Required',
            ),
            context.loc.get(
              'common.locationDisabledMessage',
              'Device location is still turned off. Please turn on GPS to continue.',
            ),
          );
        }
        return false;
      }
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      if (context.mounted) {
        await _showDeniedPopup(
          context,
          context.loc.get(
            'common.locationPermissionDeniedTitle',
            'Permission Denied',
          ),
          context.loc.get(
            'common.locationPermissionDeniedMessage',
            'You cannot perform this action without granting location permission.',
          ),
        );
      }
      return false;
    }

    if (permission == LocationPermission.deniedForever) {
      if (context.mounted) {
        await _promptOpenAppSettings(context, actionDescription);
      }
      return false;
    }

    return permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always;
  }

  static Future<bool> _promptEnableGps(
    BuildContext context,
    String? actionDescription,
  ) async {
    final title = context.loc.get(
      'common.turnOnGpsTitle',
      'Turn On Location Service',
    );
    final msg = actionDescription != null
        ? context.loc.get(
            'common.turnOnGpsActionMessage',
            '$actionDescription requires device location. Please enable GPS in device settings.',
          )
        : context.loc.get(
            'common.turnOnGpsDefaultMessage',
            'Please turn on GPS / Location services in your device settings to continue.',
          );

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: Icon(
          Icons.location_off_outlined,
          size: 36.sp,
          color: AppColors.primary,
        ),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w700),
        ),
        content: Text(
          msg,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.5.sp, color: AppColors.textSecondary),
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(false),
            child: Text(context.loc.cancel, style: TextStyle(fontSize: 14.sp)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(dialogCtx).pop(true);
              await Geolocator.openLocationSettings();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              context.loc.get('common.enableGps', 'Turn On GPS'),
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  static Future<void> _promptOpenAppSettings(
    BuildContext context,
    String? actionDescription,
  ) async {
    final title = context.loc.get(
      'common.locationBlockedTitle',
      'Location Permission Blocked',
    );
    final msg = actionDescription != null
        ? context.loc.get(
            'common.locationBlockedActionMessage',
            '$actionDescription cannot function because location access is permanently blocked. Please enable it in App Settings.',
          )
        : context.loc.get(
            'common.locationBlockedDefaultMessage',
            'Location permission is permanently denied. You cannot perform this action without enabling location permission in app settings.',
          );

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: Icon(
          Icons.settings_outlined,
          size: 36.sp,
          color: AppColors.primary,
        ),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w700),
        ),
        content: Text(
          msg,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.5.sp, color: AppColors.textSecondary),
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text(context.loc.cancel, style: TextStyle(fontSize: 14.sp)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(dialogCtx).pop();
              await Geolocator.openAppSettings();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text(
              context.loc.settings,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _showDeniedPopup(
    BuildContext context,
    String title,
    String message,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: Icon(
          Icons.error_outline_rounded,
          size: 36.sp,
          color: AppColors.primary,
        ),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w700),
        ),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.5.sp, color: AppColors.textSecondary),
        ),
        actions: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 10.h),
              ),
              child: Text(
                context.loc.ok,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
