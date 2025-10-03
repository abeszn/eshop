import 'package:eshop/pages/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eshop/models/product.dart';
import 'package:eshop/providers/cart_provider.dart';
import 'package:eshop/pages/product_details_screen.dart';
import 'package:cached_network_image/cached_network_image.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<Product> _allProducts = [
    Product(
      id: '1',
      title: 'Classic T-Shirt',
      price: 15.99,
      imageUrl: 'https://images.unsplash.com/photo-1521572267360-ee0c2909d518?w=800',
      description: 'Soft cotton T-shirt, perfect for everyday wear.',
      rating: 4.4,
    ),
    Product(
      id: '2',
      title: 'Running Sneakers',
      price: 59.99,
      imageUrl: 'https://images.unsplash.com/photo-1528701800489-20be3c2ea4f1?w=800',
      description: 'Lightweight sneakers designed for comfort.',
      rating: 4.6,
    ),
    Product(
      id: '3',
      title: 'Stylish Cap',
      price: 9.99,
      imageUrl: 'https://images.unsplash.com/photo-1542060748-10c28b62716b?w=800',
      description: 'Keep it cool with a breathable cap.',
      rating: 4.2,
    ),
    Product(
      id: '4',
      title: 'Leather Jacket',
      price: 89.99,
      imageUrl: 'https://images.unsplash.com/photo-1520975922219-8b456906c813?w=800',
      description: 'Premium leather jacket, timeless style.',
      rating: 4.8,
    ),
    Product(
      id: '5',
      title: 'Casual Shirt',
      price: 20.99,
      imageUrl: 'https://images.unsplash.com/photo-1512436991641-6745cdb1723f?w=800',
      description: 'Casual button-down for all occasions.',
      rating: 4.3,
    ),
    Product(
      id: '6',
      title: 'High Heels',
      price: 40.99,
      imageUrl: 'https://images.unsplash.com/photo-1504196606672-aef5c9cefc92?w=800',
      description: 'Elegant heels for your special nights out.',
      rating: 4.5,
    ),
  ];

  List<Product> get _filteredProducts {
    if (_query.isEmpty) return _allProducts;
    final q = _query.toLowerCase();
    return _allProducts
        .where((p) => p.title.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Shop',
            style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Consumer<CartProvider>(
            builder: (_, cartProvider, __) => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart, color: Colors.blue),
                  onPressed: () => Navigator.push(
                      context, MaterialPageRoute(builder: (_) => const CartScreen())),
                ),
                if (cartProvider.cartCount > 0)
                  Positioned(
                    right: 6,
                    top: 6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        cartProvider.cartCount.toString(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.blue),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (val) => setState(() => _query = val),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _filteredProducts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 3 / 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (ctx, i) {
                final product = _filteredProducts[i];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailsScreen(product: product),
                      ),
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    elevation: 3,
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Hero(
                            tag: 'product_${product.id}',
                            child: CachedNetworkImage(
                              imageUrl: product.imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (c, _) => Container(
                                color: Colors.grey[200],
                              ),
                              errorWidget: (c, _, __) => const Icon(Icons.broken_image),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(product.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('\$${product.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                      color: Colors.blue,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600)),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Colors.amber, size: 16),
                                  const SizedBox(width: 4),
                                  Text(product.rating.toStringAsFixed(1)),
                                ],
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 4),
                        ElevatedButton.icon(
                          onPressed: () {
                            cart.addItem(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.title} added to cart',
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                duration: const Duration(seconds: 2),
                                backgroundColor: Colors.blue[900],
                              ),
                            );
                          },
                          icon: Icon(Icons.add_shopping_cart, size: 18, color: Colors.blue[900]),
                          label: Text("Add", style: TextStyle(fontWeight: FontWeight.w500, color: Colors.blue[900])),
                          style: ElevatedButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(15),
                              ),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
