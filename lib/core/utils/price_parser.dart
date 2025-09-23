double parsePriceFlexible(dynamic value) {
  if (value == null) return 0.0;

  // لو جايلك رقم أصلاً
  if (value is num) return value.toDouble();

  // لو جايلك String
  final s = value.toString();

  // 1) شيل أي HTML (زي <img ...>)
  final noHtml = s.replaceAll(RegExp(r'<[^>]*>'), '');

  // 2) شيل أي حروف/رموز غير الأرقام وعلامات . , و -
  //    مثال: "7.00 SAR" → "7.00" ، "7.00 ريال" → "7.00"
  String numeric = noHtml.replaceAll(RegExp(r'[^\d\.,\-]'), '');

  // 3) لو في فواصل آلاف، شيل الكومّا
  numeric = numeric.replaceAll(',', '');

  // 4) جرّب التحويل
  return double.tryParse(numeric) ?? 0.0;
}
