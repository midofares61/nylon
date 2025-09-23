// lib/core/utils/platform.dart
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:io' show Platform;

bool get isMobile => !kIsWeb && (Platform.isAndroid || Platform.isIOS);
bool get isAndroid => !kIsWeb && Platform.isAndroid;
bool get isIOS => !kIsWeb && Platform.isIOS;
bool get isMacOS => !kIsWeb && Platform.isMacOS;
