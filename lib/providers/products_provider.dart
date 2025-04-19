import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starter_project/models/product.dart';

part 'products_provider.g.dart';

const List<Product> allProducts = [
  Product(
    id: '1',
    title: 'Groovy Shorts',
    price: 12,
    image: 'assets/products/shorts.png',
  ),
  Product(
    id: '2',
    title: 'Karate Kit',
    price: 34,
    image: 'assets/products/karati.png',
  ),
  Product(
    id: '3',
    title: 'Denim Jeans',
    price: 54,
    image: 'assets/products/jeans.png',
  ),
  Product(
    id: '4',
    title: 'Read Backpack',
    price: 14,
    image: 'assets/products/backpack.png',
  ),
  Product(
    id: '5',
    title: 'Drums & Sticks',
    price: 29,
    image: 'assets/products/drum.png',
  ),
  Product(
    id: '6',
    title: 'Blue Suitcase',
    price: 40,
    image: 'assets/products/suitcase.png',
  ),
  Product(
    id: '7',
    title: 'Roller Skates',
    price: 52,
    image: 'assets/products/skates.png',
  ),
  Product(
    id: '8',
    title: 'Electric Guitar',
    price: 79,
    image: 'assets/products/guitar.png',
  ),
];

//read-only providers

final productsProvider = Provider((ref) {
  return allProducts;
});

final reducedProvider = Provider((ref) {
  return allProducts.where((p) => p.price < 50);
});

//generated providers

@riverpod
List<Product> myProducts(ref) {
  return allProducts;
}

List<Product> reducedProducts(ref) {
  return allProducts.where((p) => p.price < 50).toList();
}
