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
    double averageRating = 4.5,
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
          averageRating: averageRating,
        );

  double get discount => _discount;

  set discount(double value) {
    if (value >= 0 && value <= 100) {
      _discount = value;
    }
  }

  @override
  double get price => super.price * (1 - _discount / 100);
}
