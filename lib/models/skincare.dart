import 'product.dart';

class SkincareProduct extends Product {
  String skinType;
  double volume; // ml

  SkincareProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required String image,
    required String category,
    required String brand,
    required String ingredients,
    required String benefits,
    required int stock,
    required this.skinType,
    required this.volume,
  }) : super(
         id: id,
         name: name,
         description: description,
         price: price,
         image: image,
         category: category,
         brand: brand,
         ingredients: ingredients,
         benefits: benefits,
         stock: stock,
       );
}
