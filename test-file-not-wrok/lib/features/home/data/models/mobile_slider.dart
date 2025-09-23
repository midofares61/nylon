class _JsonSafe {
  static String? str(dynamic v) {
    if (v == null) return null;
    return v.toString();
  }

  static int? int_(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    if (v is double) return v.toInt();
    if (v is String) return int.tryParse(v);
    return null;
  }
}

class ImageData {
  final String? image;
  final String? link;
  final int? sortOrder;

  const ImageData({this.image, this.link, this.sortOrder});

  factory ImageData.fromJson(Map<String, dynamic> json) {
    return ImageData(
      image: _JsonSafe.str(json['image']),
      link: _JsonSafe.str(json['link']),
      // قد تأتي "0" أو 0
      sortOrder: _JsonSafe.int_(json['sort_order']),
    );
  }

  Map<String, dynamic> toJson() => {
        'image': image,
        'link': link,
        'sort_order': sortOrder,
      };

  // مساعد للفرز الآمن
  int getSortOrderSafe() => sortOrder ?? 0;
}

class MobileSlider {
  final List<ImageData> image;
  final int? status; // أحيانًا 1/"1"
  final int? sort; // أحيانًا 0/"0"

  const MobileSlider({required this.image, this.status, this.sort});

  factory MobileSlider.fromJson(Map<String, dynamic> json) {
    final rawImages = json['image'];
    final images = (rawImages is List)
        ? rawImages
            .where((e) => e is Map)
            .map((e) => ImageData.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList()
        : <ImageData>[];

    return MobileSlider(
      image: images,
      status: _JsonSafe.int_(json['status']),
      sort: _JsonSafe.int_(json['sort']),
    );
  }

  Map<String, dynamic> toJson() => {
        'image': image.map((e) => e.toJson()).toList(),
        'status': status,
        'sort': sort,
      };

  // مساعد للفرز الآمن
  int getSortOrder() {
    if (sort != null) return sort!;
    if (image.isNotEmpty && image.first.sortOrder != null) {
      return image.first.sortOrder!;
    }
    return 0;
  }
}
