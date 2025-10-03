import 'package:flutter/material.dart';

class PaymentScreen extends StatefulWidget {
  final double total;
  final Function onPaymentSuccess;

  const PaymentScreen({
    super.key,
    required this.total,
    required this.onPaymentSuccess,
  });

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _expiryController = TextEditingController();
  final _cvvController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text("Enter Payment Details",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _cardNumberController,
                decoration: const InputDecoration(
                  labelText: "Card Number",
                  hintText: "1234 5678 9012 3456",
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue)
                  ),
                  floatingLabelStyle: TextStyle(color: Colors.blue),
                ),
                keyboardType: TextInputType.number,
                maxLength: 16,
                validator: (value) =>
                value!.length != 16 ? "Enter a valid card number" : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _expiryController,
                      decoration: const InputDecoration(
                        labelText: "Expiry Date",
                        hintText: "MM/YY",
                        border: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue)
                        ),
                        floatingLabelStyle: TextStyle(color: Colors.blue),
                      ),
                      keyboardType: TextInputType.datetime,
                      validator: (value) =>
                      value!.isEmpty ? "Enter expiry date" : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _cvvController,
                      decoration: const InputDecoration(
                        labelText: "CVV",
                        hintText: "123",
                        border: OutlineInputBorder(),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue)
                        ),
                        floatingLabelStyle: TextStyle(color: Colors.blue),
                      ),
                      keyboardType: TextInputType.number,
                      maxLength: 3,
                      validator: (value) =>
                      value!.length != 3 ? "Invalid CVV" : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Future.delayed(const Duration(seconds: 2), () {
                      Navigator.pop(context); // close loading
                      widget.onPaymentSuccess();
                    });

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const AlertDialog(
                        title: Text("Processing Payment"),
                        content: SizedBox(
                          height: 80,
                          child: Center(child: CircularProgressIndicator(color: Colors.blue)),
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  "Pay \$${widget.total.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
