import 'package:nylon/features/home/data/models/products_featured.dart';

class MobileFeatured {
  String? nameAr;
  String? nameEn;
  List<Productss>? products;
  String? limit;
  String? status;
  String? sortOrder;

  MobileFeatured(
      {this.nameAr,
      this.nameEn,
      this.products,
      this.limit,
      this.status,
      this.sortOrder});
  int getSortOrder() {
    // قد تحتاج لتحويل `sortOrder` إلى قيمة عددية
    return int.tryParse(sortOrder ?? '0') ?? 0;
  }

  MobileFeatured.fromJson(Map<String, dynamic> json) {
    nameAr = json['name_ar'];
    nameEn = json['name_en'];

    // حاول products أولاً
    if (json['products'] != null &&
        json['products'] is List &&
        (json['products'] as List).isNotEmpty) {
      products = <Productss>[];
      for (final v in (json['products'] as List)) {
        products!.add(Productss.fromJson(v));
      }
    } else if (json['products-ar'] != null &&
        json['products-ar'] is List &&
        (json['products-ar'] as List).isNotEmpty) {
      // fallback للّستة العربية
      products = <Productss>[];
      for (final v in (json['products-ar'] as List)) {
        products!.add(Productss.fromJson(v));
      }
    } else {
      products = <Productss>[];
    }

    limit = json['limit'];
    status = json['status'];
    sortOrder = json['sort_order'];
  }

  // MobileFeatured.fromJson(Map<String, dynamic> json) {
  //   nameAr = json['name_ar'];
  //   nameEn = json['name_en'];
  //   if (json['products'] != null) {
  //     products = <Productss>[];
  //     json['products'].forEach((v) {
  //       products!.add(Productss.fromJson(v));
  //     });
  //   }
  //   limit = json['limit'];
  //   status = json['status'];
  //   sortOrder = json['sort_order'];
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name_ar'] = nameAr;
    data['name_en'] = nameEn;
    if (products != null) {
      data['products'] = products!.map((v) => v.toJson()).toList();
    }
    data['limit'] = limit;
    data['status'] = status;
    data['sort_order'] = sortOrder;
    return data;
  }
}

class Productss {
  String? productId;
  String? name;
  dynamic price; // بييجي num أو String أو حتى مع HTML
  dynamic special; // نفس الفكرة
  String? description;
  dynamic quantity;
  String? image;
  String? priceTest;
  num? afterDiscount;
  List<Discounts>? offer;
  int? rating;

  Productss({
    this.productId,
    this.name,
    this.price,
    this.description,
    this.quantity,
    this.image,
    this.priceTest,
    this.afterDiscount,
    this.offer,
    this.rating,
    this.special,
  });

  /// يحوّل أي قيمة سعر (num/String + HTML) إلى double بشكل آمن
  double _parsePriceFlexible(dynamic value) {
    if (value == null) return 0.0;

    if (value is num) return value.toDouble();

    final s = value.toString();

    // 1) شيل أي HTML (زي <img ...>)
    final noHtml = s.replaceAll(RegExp(r'<[^>]*>'), '');

    // 2) شيل أي رموز غير الأرقام وعلامات . , و -
    String numeric = noHtml.replaceAll(RegExp(r'[^\d\.,\-]'), '');

    // 3) شيل فواصل الآلاف (,) وخلي العلامة العشرية نقطة
    numeric = numeric.replaceAll(',', '');

    return double.tryParse(numeric) ?? 0.0;
  }

  /// يرجّع السعر الأساسي: لو فيه special>0 استخدمه، خلاف كده price
  double _getBaseUnitPrice() {
    final p = _parsePriceFlexible(price);
    final sp = _parsePriceFlexible(special);
    return (sp > 0) ? sp : p;
  }

  /// يحسب سعر الوحدة بناءً على الكمية والعروض (offers)
  /// لو فيه أكثر من عرض ينطبق، نختار "أفضل" سعر (أقل قيمة).
  double calculatePriceWithDiscount(int currentQuantity) {
    double base = _getBaseUnitPrice();

    // لا تحاول تكمّل لو مفيش عروض
    if (offer == null || offer!.isEmpty) {
      return double.parse(base.toStringAsFixed(2));
    }

    // هات كل العروض اللي تنطبق على الكمية الحالية
    final applicable = <double>[];
    for (final d in offer!) {
      final q = int.tryParse(d.quantity ?? '') ?? 0;
      if (currentQuantity >= q) {
        applicable.add(_parsePriceFlexible(d.price));
      }
    }

    // لو مفيش عرض ينطبق استخدم السعر الأساسي
    if (applicable.isEmpty) {
      return double.parse(base.toStringAsFixed(2));
    }

    // اختار أقل سعر بين العروض المنطبقة والـ base (لو العرض أغلى من base)
    final bestOffer = applicable.reduce((a, b) => a < b ? a : b);
    final best = (bestOffer > 0) ? bestOffer : base;

    return double.parse(best.toStringAsFixed(2));
  }

  Productss.fromJson(Map<String, dynamic> json) {
    productId = json['product_id']?.toString();
    name = json['name'];
    price = json['price'];
    special = json['special'];
    description = json['description'];

    // في بعض الفيدز الكمية Boolean (توفر/عدم توفر)
    quantity = json['quantity']; // سيبها dynamic زي ما هي

    // خلي بالك: المفتاح ممكن يبقى thumb بدل image
    image = (json['image'] ?? json['thumb'])?.toString();

    rating = (json['rating'] is int)
        ? json['rating'] as int
        : int.tryParse(json['rating']?.toString() ?? '0');

    afterDiscount = (json['after_discount'] is num)
        ? json['after_discount']
        : num.tryParse(json['after_discount']?.toString() ?? '');

    if (json['offer'] != null && json['offer'] is List) {
      offer = <Discounts>[];
      for (final v in (json['offer'] as List)) {
        offer!.add(Discounts.fromJson(v));
      }
    }
  }

  // Productss.fromJson(Map<String, dynamic> json) {
  //   productId = json['product_id'];
  //   name = json['name'];
  //   price = json['price'];
  //   description = json['description'];
  //   quantity = json['quantity'];
  //   image = json['image'];
  //   rating = json['rating'];
  //   special = json['special'];
  //   afterDiscount = json['after_discount'];
  //   if (json['offer'] != null) {
  //     offer = <Discounts>[];
  //     json['offer'].forEach((v) {
  //       offer!.add(Discounts.fromJson(v));
  //     });
  //   }
  // }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['product_id'] = productId;
    data['name'] = name;
    data['price'] = price;
    data['description'] = description;
    data['quantity'] = quantity;
    data['image'] = image;
    data['rating'] = rating;
    data['after_discount'] = afterDiscount;
    if (offer != null) {
      data['offer'] = offer!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
