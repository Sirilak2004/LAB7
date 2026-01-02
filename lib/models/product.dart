class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });

  // Sample products for demo
  static List<Product> getSampleProducts() {
    return [
      const Product(
        id: '1',
        name: 'Flutter Development Book',
        description:
            'A comprehensive guide to building beautiful apps with Flutter. Covers widgets, state management, navigation, and more.',
        price: 49.99,
        imageUrl: '📘',
        category: 'Books',
      ),
      const Product(
        id: '2',
        name: 'Wireless Headphones',
        description:
            'Premium noise-canceling wireless headphones with 30-hour battery life and superior sound quality.',
        price: 199.99,
        imageUrl: '🎧',
        category: 'Electronics',
      ),
      const Product(
        id: '3',
        name: 'Smart Watch',
        description:
            'Feature-packed smartwatch with health monitoring, GPS, and 7-day battery life.',
        price: 299.99,
        imageUrl: '⌚',
        category: 'Electronics',
      ),
      const Product(
        id: '4',
        name: 'Coffee Maker',
        description:
            'Automatic coffee maker with built-in grinder and programmable brewing schedules.',
        price: 149.99,
        imageUrl: '☕',
        category: 'Home',
      ),
      const Product(
        id: '5',
        name: 'Yoga Mat',
        description:
            'Eco-friendly non-slip yoga mat with alignment markers and carrying strap.',
        price: 39.99,
        imageUrl: '🧘',
        category: 'Fitness',
      ),
    ];
  }
}
