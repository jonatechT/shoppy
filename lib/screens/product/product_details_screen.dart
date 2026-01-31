import 'package:flutter/material.dart';
import '../../models/product_model.dart';
import '../../services/whatsapp_service.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🖼 IMAGE COMPLÈTE
            SizedBox(
              height: 260,
              width: double.infinity,
              child: Image.asset(product.image, fit: BoxFit.contain),
            ),

            const SizedBox(height: 16),

            /// 🏷 NOM
            Text(
              product.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            /// 💰 PRIX
            Text(
              '${product.price} FCFA',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            /// 📄 DESCRIPTION
            const Text(
              'Description',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text(
              'Ce produit est en excellent état, soigneusement vérifié et prêt à être utilisé. '
              'Il offre de très bonnes performances et un excellent rapport qualité/prix. '
              'N’hésitez pas à contacter le vendeur pour plus de détails.',
              style: TextStyle(fontSize: 15, height: 1.4),
            ),

            const SizedBox(height: 24),

            /// 💬 BOUTON WHATSAPP
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.chat, color: Colors.white),
                label: const Text(
                  'Discuter avec le vendeur',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  WhatsappService.openWhatsApp(product.name);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
