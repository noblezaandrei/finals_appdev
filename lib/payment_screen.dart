import 'package:finals_appdev/order_service.dart';
import 'package:flutter/material.dart';
import '../cart_provider.dart';
import '../services/order_service.dart';

class PaymentScreen extends StatefulWidget {
  final CartProvider cart;

  const PaymentScreen({super.key, required this.cart});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = 'COD'; // default payment

  @override
  Widget build(BuildContext context) {
    final cart = widget.cart;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Method'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Payment Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            /// COD
            RadioListTile<String>(
              title: const Text('Cash on Delivery (COD)'),
              value: 'COD',
              groupValue: selectedMethod,
              onChanged: (String? value) {
                setState(() => selectedMethod = value!);
              },
            ),

            /// GCASH
            RadioListTile<String>(
              title: const Text('GCash'),
              value: 'GCASH',
              groupValue: selectedMethod,
              onChanged: (String? value) {
                setState(() => selectedMethod = value!);
              },
            ),

            /// MAYA
            RadioListTile<String>(
              title: const Text('Maya'),
              value: 'MAYA',
              groupValue: selectedMethod,
              onChanged: (String? value) {
                setState(() => selectedMethod = value!);
              },
            ),

            const Spacer(),

            Text(
              'Total: ₱${cart.totalPrice.toStringAsFixed(0)}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await saveOrderToFirebase(cart, selectedMethod);

                  cart.clearCart();

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Order placed successfully'),
                    ),
                  );

                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Place Order'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
