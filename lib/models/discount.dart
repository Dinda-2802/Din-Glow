import 'product.dart';

class Discount extends Product {
  double _discount;

  Discount({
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
    required double discount,    
  })  : _discount = discount,
        super(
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

  double get discount => _discount;

  set discount(double value) {
    if (value >= 0 && value <= 100) {
      _discount = value;
    }
  }

  /// Override harga agar otomatis terpotong diskon
  @override
  double get price => super.price * (1 - _discount / 100);
}
