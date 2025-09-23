import 'package:nylon/features/home/data/models/products_featured.dart';
import 'package:nylon/features/home/data/models/mobile_slider.dart';

class FullCategory {
  List<ProductsFeatured>? productsFeatured;
  List<MobileSlider>? mobileSlider; // ⬅️ أضفته هنا

  FullCategory({this.productsFeatured, this.mobileSlider});

  FullCategory.fromJson(Map<String, dynamic> json) {
    if (json['products_featured'] != null) {
      productsFeatured = <ProductsFeatured>[];
      json['products_featured'].forEach((v) {
        productsFeatured!.add(ProductsFeatured.fromJson(v));
      });
    }

    if (json['mobile_slider'] != null) {
      mobileSlider = <MobileSlider>[];
      json['mobile_slider'].forEach((v) {
        mobileSlider!.add(MobileSlider.fromJson(v));
      });

      // ⬅️ هنا تقدر تفرز الـ mobileSlider
      mobileSlider!
          .sort((a, b) => a.getSortOrder().compareTo(b.getSortOrder()));
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (productsFeatured != null) {
      data['products_featured'] =
          productsFeatured!.map((v) => v.toJson()).toList();
    }
    if (mobileSlider != null) {
      data['mobile_slider'] = mobileSlider!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
