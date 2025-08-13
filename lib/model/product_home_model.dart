// To parse this JSON data, do
//
//     final productHomeRespoonse = productHomeRespoonseFromJson(jsonString);

import 'dart:convert';

ProductHomeRespoonse productHomeRespoonseFromJson(String str) =>
    ProductHomeRespoonse.fromJson(json.decode(str));

String productHomeRespoonseToJson(ProductHomeRespoonse data) =>
    json.encode(data.toJson());

class ProductHomeRespoonse {
  Meta meta;
  List<Datum> data;

  ProductHomeRespoonse({required this.meta, required this.data});

  factory ProductHomeRespoonse.fromJson(Map<String, dynamic> json) =>
      ProductHomeRespoonse(
        meta: Meta.fromJson(json["meta"]),
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "meta": meta.toJson(),
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class Datum {
  String id;
  String name;
  String category;
  String slug;
  String productImageUrl;
  int sellingPrice;
  int itemSellCount;
  int productStock;

  Datum({
    required this.id,
    required this.name,
    required this.category,
    required this.slug,
    required this.productImageUrl,
    required this.sellingPrice,
    required this.itemSellCount,
    required this.productStock,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    name: json["name"],
    category: json["category"],
    slug: json["slug"],
    productImageUrl: json["product_image_url"],
    sellingPrice: json["selling_price"],
    itemSellCount: json["item_sell_count"],
    productStock: json["product_stock"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "category": category,
    "slug": slug,
    "product_image_url": productImageUrl,
    "selling_price": sellingPrice,
    "item_sell_count": itemSellCount,
    "product_stock": productStock,
  };
}

class Meta {
  String message;
  int code;
  String status;
  Pagination pagination;

  Meta({
    required this.message,
    required this.code,
    required this.status,
    required this.pagination,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    message: json["message"],
    code: json["code"],
    status: json["status"],
    pagination: Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "code": code,
    "status": status,
    "pagination": pagination.toJson(),
  };
}

class Pagination {
  int page;
  int limit;
  int totalitems;
  int totalpage;

  Pagination({
    required this.page,
    required this.limit,
    required this.totalitems,
    required this.totalpage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    page: json["page"],
    limit: json["limit"],
    totalitems: json["totalitems"],
    totalpage: json["totalpage"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "limit": limit,
    "totalitems": totalitems,
    "totalpage": totalpage,
  };
}
