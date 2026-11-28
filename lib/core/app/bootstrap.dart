import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/shared/notifications/presentation/providers/notifications_provider.dart';
import '../constants/storage_keys.dart';
import '../enums/app_enum.dart';
import '../localization/app_language.dart';
import '../localization/app_localization.dart';
import '../localization/localization_provider.dart';
import '../services/notification_service.dart';
import '../services/notification_socket_service.dart';
import '../session/session_manager.dart';
import '../storage/storage_provider.dart';
import '../utils/logger.dart';
import '../utils/performance_monitor.dart';

Future<void> bootstrap({required Widget app}) async {
  WidgetsFlutterBinding.ensureInitialized();

  // Bounded in-memory image cache to prevent OOM on lower-end (2GB-3GB RAM) devices
  PaintingBinding.instance.imageCache.maximumSize = 100;
  PaintingBinding.instance.imageCache.maximumSizeBytes = 50 * 1024 * 1024; // 50 MB

  PerformanceMonitor.start();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    AppLogger.error('Flutter Framework Error', error: details.exception, stackTrace: details.stack);
    if (kDebugMode) {
      debugPrint('Flutter error: ${details.exception}');
      debugPrintStack(stackTrace: details.stack);
    }
  };

  PlatformDispatcher.instance.onError = (error, stackTrace) {
    AppLogger.error('Uncaught Application Error', error: error, stackTrace: stackTrace);
    if (kDebugMode) {
      debugPrint('Uncaught application error: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
    return true;
  };

  ErrorWidget.builder = (FlutterErrorDetails details) {
    if (kDebugMode) {
      return ErrorWidget(details.exception);
    }
    return Material(
      color: const Color(0xFFF8F9FA),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.error_outline_rounded, color: Color(0xFFC8102E), size: 30),
              SizedBox(height: 8),
              Text(
                'Something went wrong',
                style: TextStyle(fontSize: 13, color: Color(0xFF666666), fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  };

  // Parallelize SharedPreferences initialization & base English localization
  final prefsFuture = SharedPreferences.getInstance();
  final englishLocFuture = AppLocalization.load(AppLanguage.english);

  final sharedPreferences = await prefsFuture;
  final savedRoleStr = sharedPreferences.getString(StorageKeys.userRole);
  final savedRole = UserRoleExtension.fromString(savedRoleStr);
  final savedLangCode = savedRole != null
      ? (sharedPreferences.getString(AppLanguageNotifier.roleStorageKey(savedRole)) ??
          sharedPreferences.getString(StorageKeys.selectedLanguage))
      : sharedPreferences.getString(StorageKeys.selectedLanguage);
  final initialLanguage = AppLanguage.fromCode(savedLangCode);
  AppLanguageNotifier.activeLanguageCode = initialLanguage.code;

  if (initialLanguage == AppLanguage.english) {
    await englishLocFuture;
  } else {
    await Future.wait([
      englishLocFuture,
      AppLocalization.load(initialLanguage),
    ]);
  }

  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(sharedPreferences)],
  );

  final pushService = container.read(pushNotificationServiceProvider);
  final socketService = container.read(notificationSocketServiceProvider);
  final sessionManager = container.read(sessionManagerProvider);

  pushService.onTokenRotated = (_) async {
    if (container.read(authProvider).isAuthenticated) {
      await container.read(authProvider.notifier).heartbeatCheck(throttle: false);
    }
  };
  pushService.onNotificationOpened = () {
    if (container.read(authProvider).isAuthenticated) {
      container.read(notificationsProvider.notifier).refresh();
    }
  };

  sessionManager.registerAsyncCleanupCallback(() async {
    socketService.disconnect();
    await pushService.clearTokenOnLogout();
  });

  // Launch the application first (Stage 1 bootstrap) to minimize cold start time
  try {
    runApp(UncontrolledProviderScope(container: container, child: app));
  } catch (error, stackTrace) {
    debugPrint('Bootstrap error: $error');
    debugPrintStack(stackTrace: stackTrace);
    container.dispose();
    rethrow;
  }
}
