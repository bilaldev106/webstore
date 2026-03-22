import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:exam_flutter/models/product.dart';
import 'package:exam_flutter/screens/product_detail_screen.dart';
import 'package:exam_flutter/screens/cart_screen.dart';
import 'package:exam_flutter/providers/cart_provider.dart';

class ProductListScreen extends StatelessWidget {
  static const routeName = '/products';

  const ProductListScreen({super.key});

  static final List<Product> _products = [
    Product(
      id: 'p1',
      name: 'Black T-Shirt',
      price: 29.99,
      description: 'A classic black t-shirt made from 100% cotton.',
      imageUrl: 'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a',
    ),
    Product(
      id: 'p2',
      name: 'White Sneakers',
      price: 59.99,
      description: 'Minimalist white sneakers for everyday wear.',
      imageUrl: 'https://images.unsplash.com/photo-1543508282-6319a3e2621f',
    ),
    Product(
      id: 'p4',
      name: 'Ceramic Mug',
      price: 15.00,
      description: 'White ceramic mug with black handle.',
      imageUrl: 'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d',
    ),
    Product(
      id: 'p5',
      name: 'Black Hoodie',
      price: 49.99,
      description: 'Comfortable black hoodie for cold days.',
      imageUrl: 'https://images.unsplash.com/photo-1556905055-8f358a7a47b2',
    ),
    Product(
      id: 'p6',
      name: 'Mechanical Watch',
      price: 199.99,
      description: 'Elegant automatic watch with leather strap.',
      imageUrl: 'https://images.unsplash.com/photo-1524592094714-0f0654e20314',
    ),
    Product(
      id: 'p7',
      name: 'Wireless Headphones',
      price: 89.99,
      description: 'Noise-cancelling over-ear headphones.',
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e',
    ),
    Product(
      id: 'p9',
      name: 'Black Backpack',
      price: 45.00,
      description: 'Durable backpack for travel and work.',
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62',
    ),
    Product(
      id: 'p10',
      name: 'Sunglasses',
      price: 25.00,
      description: 'Classic aviator sunglasses.',
      imageUrl: 'https://images.unsplash.com/photo-1511499767150-a48a237f0083',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          Consumer<CartProvider>(
            builder: (_, cart, ch) =>
                Badge(label: Text(cart.itemCount.toString()), child: ch!),
            child: IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () {
                Navigator.of(context).pushNamed(CartScreen.routeName);
              },
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: GridView.builder(
            padding: const EdgeInsets.all(10.0),
            itemCount: _products.length,
            itemBuilder: (ctx, i) => _ProductItem(product: _products[i]),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent:
                  200, // Responsive: items will be at most 200px wide
              childAspectRatio: 0.7,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductItem extends StatelessWidget {
  final Product product;

  const _ProductItem({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(ProductDetailScreen.routeName, arguments: product);
      },
      child: Card(
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Hero(
                tag: product.id,
                child: Image.network(
                  product.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, error, stackTrace) =>
                      const Center(child: Icon(Icons.broken_image)),
                  loadingBuilder:
                      (
                        BuildContext context,
                        Widget child,
                        ImageChunkEvent? loadingProgress,
                      ) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: FittedBox(
                          alignment: Alignment.centerLeft,
                          fit: BoxFit.scaleDown,
                          child: Text('\$${product.price}'),
                        ),
                      ),
                      Consumer<CartProvider>(
                        builder: (ctx, cart, _) {
                          return IconButton(
                            icon: const Icon(Icons.add_shopping_cart, size: 20),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () {
                              cart.addItem(product);
                              ScaffoldMessenger.of(
                                context,
                              ).hideCurrentSnackBar();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Added to cart!'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },
                            color: Colors.black,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
