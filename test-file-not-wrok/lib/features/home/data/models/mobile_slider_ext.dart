import 'package:nylon/features/home/data/models/mobile_slider.dart';

extension MobileSliderCompat on MobileSlider {
  /// احتفاظ بالتوافق مع الكود القديم:
  /// - لو عندك حقل sort في الموديل (int?) هنستخدمه
  /// - وإلا هنحاول نستخدم sort_order لأول صورة (إن وجد)
  /// - وإلا هنرجّع 0
  int getSortOrder() {
    final s = sort; // من الموديل الجديد (int?)
    if (s != null) return s;
    // fallback: أول صورة
    if (image.isNotEmpty) {
      final first = image.first;
      if (first.sortOrder != null) return first.sortOrder!;
    }
    return 0;
  }
}
