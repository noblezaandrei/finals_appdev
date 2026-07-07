import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../cart_provider.dart';
import 'package:flutter/material.dart';

Future<void> saveOrderToFirebase(
  CartProvider cart,
  String paymentMethod,
) async {
  final user = FirebaseAuth.instance.currentUser;

  if (user == null) {
    debugPrint("User not logged in");
    return;
  }

  await FirebaseFirestore.instance.collection('orders').add({
    'userId': user.uid,
    'items': cart.items.map((item) => {
          'title': item.title,
          'price': item.price,
          'quantity': item.quantity,
          'image': item.image,
        }).toList(),
    'totalPrice': cart.totalPrice,
    'paymentMethod': paymentMethod,
    'createdAt': FieldValue.serverTimestamp(),
  });
}

