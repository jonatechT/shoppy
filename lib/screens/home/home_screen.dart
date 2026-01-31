import 'package:flutter/material.dart';
import '../../widgets/promo_card.dart';
import '../../widgets/category_chip.dart';
import '../../widgets/product_card.dart';
import '../../data/products.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 Carte promotionnelle
            PromoCard(),

            const SizedBox(height: 16),

            /// 🔹 Boutons horizontaux
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  CategoryChip(title: 'Catégorie'),
                  CategoryChip(title: 'Les plus achetés'),
                  CategoryChip(title: 'Tendance'),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 🔹 Produits
            GridView.builder(
              itemCount: products.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.70,
              ),
              itemBuilder: (context, index) {
                return ProductCard(product: products[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
