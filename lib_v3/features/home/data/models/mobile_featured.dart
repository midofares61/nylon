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
    if (json['products'] != null) {
      products = <Productss>[];
      json['products'].forEach((v) {
        products!.add(new Productss.fromJson(v));
      });
    }
    limit = json['limit'];
    status = json['status'];
    sortOrder = json['sort_order'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name_ar'] = this.nameAr;
    data['name_en'] = this.nameEn;
    if (this.products != null) {
      data['products'] = this.products!.map((v) => v.toJson()).toList();
    }
    data['limit'] = this.limit;
    data['status'] = this.status;
    data['sort_order'] = this.sortOrder;
    return data;
  }
}

class Productss {
  String? productId;
  String? name;
  dynamic price;
  dynamic special;
  String? description;
  dynamic quantity;
  String? image;
  String? priceTest;
  num? afterDiscount;
  List<Discounts>? offer;
  int? rating;



  Productss(
      {this.productId,
      this.name,
      this.price,
      this.description,
      this.quantity,
      this.image,
      this.priceTest,
      this.afterDiscount,
      this.offer,
      this.rating,
      this.special


      });

double calculatePriceWithDiscount(int currentQuantity) {
  double finalPrice = 0.0;

  // التحقق من العروض
  if (offer != null && offer!.isNotEmpty) {
    for (var discount in offer!) {
      if (currentQuantity >= int.parse(discount.quantity!)) {
        // تحويل السعر في العرض إلى double في جميع الحالات
        finalPrice = _convertToDouble(discount.price);
        return double.parse(finalPrice.toStringAsFixed(2)); // ضبط رقمين بعد العلامة العشرية
      }
    }
  }

  // تحويل السعر الأساسي للمنتج إلى double
  finalPrice = _convertToDouble(price!=0?price:special);

  // إرجاع السعر مع رقمين بعد العلامة العشرية
  return double.parse(finalPrice.toStringAsFixed(2));
}

// دالة مساعدة لتحويل السعر إلى double
double _convertToDouble(dynamic value) {
  if (value is int) {
    return value.toDouble();
  } else if (value is double) {
    return value;
  } else if (value is String) {
    
    return num.parse(value).toDouble();
  } else {
    return 0.0; // قيمة افتراضية إذا لم يكن السعر من الأنواع المعروفة
  }
}



  Productss.fromJson(Map<String, dynamic> json) {
    productId = json['product_id'];
    name = json['name'];
    price = json['price'];
    description = json['description'];
    quantity = json['quantity'];
    image = json['image'];
    rating=json['rating'];
    special=json["special"];
    afterDiscount = json['after_discount'];
       if (json['offer'] != null) {
      offer = <Discounts>[];
      json['offer'].forEach((v) {
        offer!.add(new Discounts.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_id'] = this.productId;
    data['name'] = this.name;
    data['price'] = this.price;
    data['description'] = this.description;
    data['quantity'] = this.quantity;
    data['image'] = this.image;
    data['rating']=this.rating;
    data['after_discount']=this.afterDiscount;
     if (this.offer != null) {
      data['offer'] = this.offer!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
