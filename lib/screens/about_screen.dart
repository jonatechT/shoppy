import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('À propos de Shoppy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Shoppy – Une nouvelle vision du commerce',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'Shoppy est une plateforme de commerce moderne pensée pour rendre '
              'l’achat de produits plus accessible, plus flexible et plus humain. '
              'Elle met en relation acheteurs et vendeurs tout en proposant des '
              'solutions adaptées aux réalités économiques de chacun.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            SizedBox(height: 16),
            Text(
              'Des modalités de paiement adaptées à tous',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Chez Shoppy, nous comprenons que tout le monde ne peut pas toujours '
              'payer un produit en une seule fois. C’est pourquoi nous proposons '
              'des modalités de paiement flexibles permettant à un utilisateur '
              'd’acquérir un produit, puis de solder le reste du montant ultérieurement. '
              'Cette approche vise à démocratiser l’accès aux biens essentiels et '
              'à offrir plus de liberté financière à nos utilisateurs.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            SizedBox(height: 16),
            Text(
              'Bons d’achat et avantages exclusifs',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Shoppy met également à disposition des bons d’achat permettant de '
              'réduire le coût des produits et de récompenser la fidélité de ses '
              'utilisateurs. Ces avantages contribuent à rendre l’expérience '
              'd’achat plus attractive tout en valorisant la confiance accordée '
              'à la plateforme.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            SizedBox(height: 16),
            Text(
              'Un système d’affiliation gagnant-gagnant',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Grâce à son système d’affiliation, Shoppy permet à chacun de '
              'participer à la croissance de la plateforme. Les utilisateurs '
              'peuvent recommander des produits ou des vendeurs et bénéficier '
              'd’avantages en retour. Ce modèle favorise une communauté active, '
              'engagée et solidaire.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            SizedBox(height: 16),
            Text(
              'Une forte présence et un impact réel',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Shoppy s’inscrit comme un acteur engagé du commerce local et digital. '
              'La plateforme offre une visibilité accrue aux vendeurs tout en '
              'permettant aux acheteurs de trouver rapidement des produits fiables '
              'et accessibles. Son impact se traduit par une meilleure circulation '
              'des opportunités économiques et un renforcement de la confiance '
              'entre les acteurs du marché.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            SizedBox(height: 16),
            Text(
              'Notre engagement',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Shoppy s’engage à proposer une plateforme simple, sécurisée et '
              'évolutive, centrée sur les besoins réels des utilisateurs. '
              'Notre ambition est de bâtir un écosystème de confiance où acheter '
              'et vendre devient une expérience accessible, équitable et durable.',
              style: TextStyle(fontSize: 14, height: 1.6),
            ),
            SizedBox(height: 24),
            Text(
              'Shoppy – Des solutions accessibles pour un commerce plus juste.',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
