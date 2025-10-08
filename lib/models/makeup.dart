import 'product.dart';

class MakeUpProduct extends Product {
  final String shade;
  final bool waterproof;

  MakeUpProduct({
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
    required this.shade,
    required this.waterproof,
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
