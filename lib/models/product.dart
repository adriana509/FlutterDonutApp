enum ProductCategory {
  donuts,
  candy,
  cake,
  cupcake,
  drink,
}

class Product {
  final String id;
  final String name;
  final String brand;
  final String imageAsset;
  final double price;
  final int colorHex;
  final ProductCategory category;

  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.imageAsset,
    required this.price,
    required this.colorHex,
    required this.category,
  });
}

const List<Product> kAllProducts = [
  // DONUTS
  Product(
    id: 'd1',
    name: 'Chocolate',
    brand: 'Dunkins',
    imageAsset: 'lib/images/donut/rosquilla.png',
    price: 25,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.donuts,
  ),
  Product(
    id: 'd0',
    name: 'Caramel',
    brand: 'Dunkins',
    imageAsset: 'lib/images/donut/rosquilla1.png',
    price: 30,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.donuts,
  ),
  Product(
    id: 'd2',
    name: 'Orange',
    brand: 'Dunkins',
    imageAsset: 'lib/images/donut/rosquilla5.png',
    price: 35,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.donuts,
  ),
  Product(
    id: 'd3',
    name: 'Strawberry',
    brand: 'Dunkins',
    imageAsset: 'lib/images/donut/rosquilla3.png',
    price: 20,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.donuts,
  ),
 
  // CANDY
  Product(
    id: 'c1',
    name: 'Chocolate Bar',
    brand: 'Sweet treat',
    imageAsset: 'lib/images/treat/treat.png',
    price: 15,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.candy,
  ),
  Product(
    id: 'c2',
    name: 'Jelly',
    brand: 'Sweet treat',
    imageAsset: 'lib/images/treat/treat1.png',
    price: 25,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.candy,
  ),
  Product(
    id: 'c3',
    name: 'Cookie',
    brand: 'Sweet treat',
    imageAsset: 'lib/images/treat/treat2.png',
    price: 8,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.candy,
  ),
  
  // CAKE
  Product(
    id: 'k1',
    name: 'Chocolate Cake',
    brand: 'Bakery',
    imageAsset: 'lib/images/cake/pastel.png',
    price: 100,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.cake,
  ),
  Product(
    id: 'k2',
    name: 'Strawberry Cake',
    brand: 'Bakery',
    imageAsset: 'lib/images/cake/pastel1.png',
    price: 110,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.cake,
  ),


  // CUPCAKE
  Product(
    id: 'cp1',
    name: 'Red Velvet',
    brand: 'Cupcake',
    imageAsset: 'lib/images/cupca/magdalena.png',
    price: 35,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.cupcake,
  ),
  Product(
    id: 'cp2',
    name: 'Chocolate Chip',
    brand: 'Cupcake',
    imageAsset: 'lib/images/cupca/magdalena2.png',
    price: 30,
    colorHex:0xFFE8F4FD,
    category: ProductCategory.cupcake,
  ),
  Product(
    id: 'cp3',
    name: 'Strawberry',
    brand: 'Cupcake',
    imageAsset: 'lib/images/cupca/magdalena1.png',
    price: 32,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.cupcake,
  ),
  
  // DRINK
  Product(
    id: 'dr1',
    name: 'Coffe',
    brand: 'Drinks',
    imageAsset: 'lib/images/milk/agitar.png',
    price: 28,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.drink,
  ),
  Product(
    id: 'dr2',
    name: 'Chocolate Shake',
    brand: 'Drinks',
    imageAsset: 'lib/images/milk/batido2.png',
    price: 30,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.drink,
  ),
  Product(
    id: 'dr3',
    name: 'Strawberrry Shake',
    brand: 'Drinks',
    imageAsset: 'lib/images/milk/batido3.png',
    price: 26,
    colorHex: 0xFFE8F4FD,
    category: ProductCategory.drink,
  ),
];

// Helper functions
List<Product> getProductsByCategory(ProductCategory category) {
  return kAllProducts.where((product) => product.category == category).toList();
}

List<Product> getDonuts() => getProductsByCategory(ProductCategory.donuts);
List<Product> getCandy() => getProductsByCategory(ProductCategory.candy);
List<Product> getCake() => getProductsByCategory(ProductCategory.cake);
List<Product> getCupcake() => getProductsByCategory(ProductCategory.cupcake);
List<Product> getDrink() => getProductsByCategory(ProductCategory.drink);


