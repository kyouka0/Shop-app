class Product {
  final String name;
  final String imageUrl;
  final int price;
  final String description;

  Product({
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.description,
  });
}

class ProductModel {
  final List<Product> products;

  ProductModel({required this.products});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    List<Product> temp = json["response"].map<Product>((p) {
      return Product(
        name: p["name"],
        imageUrl: p["imageUrl"],
        price: p["price"],
        description: p["description"],
      );
    }).toList();
    return ProductModel(products: temp);
  }
}
