class ProductModel {
  final int id;
  final String name;
  final String image;
  int quantity;
  final double price;
  final String weight;

  ProductModel({
    required this.id,
    required this.name,
    required this.image,
    required this.quantity,
    required this.price,
    this.weight = '1kg',
  });

  ProductModel copyWith({
    int? id,
    String? name,
    String? image,
    int? quantity,
    double? price,
    String? weight,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      weight: weight ?? this.weight,
    );
  }
}

List<ProductModel> allProducts = [
  ProductModel(
    id: 1,
    name: 'Apple',
    image: 'assets/images/apple.png',
    quantity: 1,
    price: 3.5,
    weight: '1kg',
  ),
  ProductModel(
    id: 2,
    name: 'Banana',
    image: 'assets/images/banana.png',
    quantity: 1,
    price: 2.0,
    weight: '1kg',
  ),
  ProductModel(
    id: 3,
    name: 'Orange',
    image: 'assets/images/apple.png',
    quantity: 1,
    price: 4.0,
    weight: '1kg',
  ),
  ProductModel(
    id: 4,
    name: 'Grapes',
    image: 'assets/images/banana.png',
    quantity: 1,
    price: 5.0,
    weight: '1kg',
  ),
  ProductModel(
    id: 5,
    name: 'Mango',
    image: 'assets/images/apple.png',
    quantity: 1,
    price: 6.0,
    weight: '1kg',
  ),
  ProductModel(
    id: 6,
    name: 'Mayonnaise',
    image: 'assets/images/American-Garden-Mayonnaise-Eggless-473ml 2.png',
    quantity: 1,
    price: 5.99,
    weight: '473ml',
  ),
  ProductModel(
    id: 7,
    name: 'Egg Noodle',
    image: 'assets/images/egg-noodle (1) 2.png',
    quantity: 1,
    price: 2.5,
    weight: '1 pack',
  ),
  ProductModel(
    id: 8,
    name: 'Juice',
    image: 'assets/images/tree-top-juice-apple-grape-64oz 1.png',
    quantity: 1,
    price: 4.99,
    weight: '64oz',
  ),
  ProductModel(
    id: 9,
    name: 'Detergent',
    image: 'assets/images/92f1ea7dcce3b5d06cd1b1418f9b9413 3.png',
    quantity: 1,
    price: 8.99,
    weight: '1L',
  ),
  ProductModel(
    id: 10,
    name: 'Soft Drink',
    image: 'assets/images/pngfuel 4.png',
    quantity: 1,
    price: 1.5,
    weight: '500ml',
  ),
  ProductModel(
    id: 11,
    name: 'Water',
    image: 'assets/images/pngfuel 5.png',
    quantity: 1,
    price: 0.99,
    weight: '1L',
  ),
  ProductModel(
    id: 12,
    name: 'Snacks',
    image: 'assets/images/pngfuel 6.png',
    quantity: 1,
    price: 3.5,
    weight: '1 pack',
  ),
  ProductModel(
    id: 13,
    name: 'Chips',
    image: 'assets/images/rp_24790392_0053554627_l 2.png',
    quantity: 1,
    price: 2.99,
    weight: '1 pack',
  ),
];

// Keep for backward compatibility
List<ProductModel> exProducts = allProducts;
List<ProductModel> offerProducts = allProducts;
