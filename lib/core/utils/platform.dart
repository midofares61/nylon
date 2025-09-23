// lib/core/platform/platform.dart
import 'dart:io' show Platform;

const bool kEnableFirebase =
    bool.fromEnvironment('ENABLE_FIREBASE', defaultValue: true);

bool get isMobile => Platform.isAndroid || Platform.isIOS;
bool get isFirebaseEnabledOnThisPlatform => kEnableFirebase && isMobile;
