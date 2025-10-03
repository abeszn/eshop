import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:eshop/providers/cart_provider.dart';
import 'package:eshop/pages/payment_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),), centerTitle: true),
      body: cart.items.isEmpty
          ? const Center(child: Text("Your cart is empty 🛒", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.blue),))
          : Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text("Customer Information",
                  style: TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue)
                  ),
                  floatingLabelStyle: TextStyle(color: Colors.blue),
                ),
                validator: (value) =>
                value!.isEmpty ? "Enter your name" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                    labelText: "Email", border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue)
                  ),
                  floatingLabelStyle: TextStyle(color: Colors.blue),
                ),
                validator: (value) => value!.isEmpty || !value.contains("@")
                    ? "Enter a valid email"
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                    labelText: "Shipping Address",
                    border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue)
                  ),
                  floatingLabelStyle: TextStyle(color: Colors.blue),
                ),
                maxLines: 2,
                validator: (value) =>
                value!.isEmpty ? "Enter your address" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PaymentScreen(
                          total: cart.totalPrice,
                          onPaymentSuccess: () {
                            final orderId =
                            DateTime.now().millisecondsSinceEpoch
                                .toString();
                            showDialog(
                              context: context,
                              builder: (_) => AlertDialog(
                                title: const Text("Order Placed 🎉", style: TextStyle(color: Colors.blue,
                                fontWeight: FontWeight.bold)),
                                backgroundColor: Colors.white,
                                content: Text(
                                  "Thank you, ${_nameController.text}!\n\n"
                                      "Your order #$orderId has been placed successfully.",
                                  style: TextStyle(color: Colors.black),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      Navigator.popUntil(
                                          context, (route) => route.isFirst);
                                      cart.clearCart();
                                    },
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.blue
                                    ),
                                    child: const Text("OK"),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Proceed to Payment"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
