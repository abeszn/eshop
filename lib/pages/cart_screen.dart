import 'package:eshop/pages/checkout_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eshop/providers/cart_provider.dart';
import 'package:eshop/models/product.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Your Cart", style: TextStyle(fontWeight: FontWeight.bold,
      color: Colors.blue),
      ), centerTitle: true),
      body: cart.items.isEmpty
          ? const Center(
        child: Text("Your cart is empty 🛒",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.blue)),
      )
          : ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: cart.items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (ctx, i) {
          final cartItem = cart.items.values.toList()[i];
          return Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15)),
            elevation: 3,
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 55,
                  height: 55,
                  child: CachedNetworkImage(
                    imageUrl: cartItem.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (c, _) => Container(color: Colors.grey[200]),
                    errorWidget: (c, _, __) => const Icon(Icons.broken_image),
                  ),
                ),
              ),
              title: Text(cartItem.title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Text("\$${cartItem.price.toStringAsFixed(2)}",
                  style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600)),
              trailing: SizedBox(
                width: 120,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                      onPressed: () => cart.decreaseQuantity(cartItem.id),
                    ),
                    Text(cartItem.quantity.toString(),
                        style: const TextStyle(fontSize: 16)),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline, color: Colors.green),
                      onPressed: () => cart.addItem(
                        Product(
                          id: cartItem.id,
                          title: cartItem.title,
                          price: cartItem.price,
                          imageUrl: cartItem.imageUrl,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey[300]!),
            bottom: BorderSide(color: Colors.grey[300]!)
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Total: \$${cart.totalPrice.toStringAsFixed(2)}",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => CheckoutScreen())),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                foregroundColor: Colors.white,
                backgroundColor: Colors.blue,
              ),
              child: const Text("Checkout",
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
