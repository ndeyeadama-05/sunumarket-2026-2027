
final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

// Le panier associe l'identifiant du produit à sa quantité.
Map<int, int> panier = {};

// EXERCICE 1 : Trouver un produit

Map<String, dynamic>? trouverProduit(int id) {
  for (var produit in catalogue) {
    if (produit['id'] == id) {
      return produit;
    }
  }

  return null;
}

// EXERCICE 2 : Ajouter au panier

void ajouterAuPanier(
  Map<int, int> panier,
  int idProduit, {
  int quantite = 1,
}) {
  Map<String, dynamic>? produit = trouverProduit(idProduit);

  if (produit == null) {
    print('Produit introuvable');
  } else {
    if (panier.containsKey(idProduit)) {
      panier[idProduit] = panier[idProduit]! + quantite;
    } else {
      panier[idProduit] = quantite;
    }
  }
}

// EXERCICE 3 : Retirer du panier

void retirerDuPanier(
  Map<int, int> panier,
  int idProduit,
) {
  if (panier.containsKey(idProduit)) {
    panier[idProduit] = panier[idProduit]! - 1;

    if (panier[idProduit] == 0) {
      panier.remove(idProduit);
    }
  }
}

// EXERCICE 4 : Calculer le sous-total

double sousTotal(Map<int, int> panier) {
  double total = 0;

  for (var element in panier.entries) {
    Map<String, dynamic>? produit =
        trouverProduit(element.key);

    if (produit != null) {
      total += produit['price'] * element.value;
    }
  }

  return total;
}

// Fonction pour calculer les réductions.

double reductionPromo(String code, double montant) {
  switch (code) {
    case 'BIENVENUE':
      return montant * 0.10;

    case 'TABASKI':
      return montant * 0.20;

    case 'SUNU5':
      return 5.0;

    default:
      print('Code promo invalide');
      return 0.0;
  }
}

// EXERCICE 5 : Afficher le reçu

void afficherRecu(
  Map<int, int> panier, {
  String? codePromo,
}) {
  print('\n==== Reçu SunuMarket ====');

  // Affichage des produits et de leurs quantités.
  for (var element in panier.entries) {
    Map<String, dynamic>? produit =
        trouverProduit(element.key);

    if (produit != null) {
      double prixLigne = produit['price'] * element.value;

      print(
        "${produit['title']} x${element.value} : "
        "${prixLigne.toStringAsFixed(2)} €",
      );
    }
  }

  // Calcul du sous-total.
  double montant = sousTotal(panier);

  print('Sous-total : ${montant.toStringAsFixed(2)} €');

  // Calcul de la réduction.
  double reduction = 0;

  if (codePromo != null) {
    reduction = reductionPromo(codePromo, montant);
  }

  double montantApresReduction = montant - reduction;

  if (codePromo != null) {
    print(
      'Réduction ($codePromo) : '
      '-${reduction.toStringAsFixed(2)} €',
    );
  }

  // Les frais de livraison sont calculés après la réduction.
  double livraison = montantApresReduction >= 50 ? 0 : 5;

  if (livraison == 0) {
    print('Livraison : offerte');
  } else {
    print(
      'Livraison : ${livraison.toStringAsFixed(2)} €',
    );
  }

  // Calcul du montant final.
  double total = montantApresReduction + livraison;

  // Conversion en francs CFA.
  int totalFcfa = (total * 655.957).round();

  print(
    'Total : ${total.toStringAsFixed(2)} € '
    'soit $totalFcfa FCFA',
  );

  print('=========================');
}

void main() {
  // SCÉNARIO DEMANDÉ PAR LE PROFESSEUR

  print('--- Gestion du panier SunuMarket ---');

  // Ajouter le sac (id 1).
  ajouterAuPanier(panier, 1);

  // Ajouter 3 t-shirts (id 2).
  ajouterAuPanier(panier, 2, quantite: 3);

  // Ajouter 2 disques durs (id 5).
  ajouterAuPanier(panier, 5, quantite: 2);

  // Ajouter un troisième disque dur.
  ajouterAuPanier(panier, 5);

  // Retirer un disque dur.
  retirerDuPanier(panier, 5);

  // Essayer d'ajouter un produit qui n'existe pas.
  ajouterAuPanier(panier, 42);

  // Afficher le reçu avec le code TABASKI.
  afficherRecu(panier, codePromo: 'TABASKI');

  // BONUS : Trier une copie du catalogue par prix croissant.

  print('\n--- Bonus : les 3 produits les moins chers ---');

  List<Map<String, dynamic>> catalogueTrie =
      List<Map<String, dynamic>>.from(catalogue);

  catalogueTrie.sort((a, b) {
    return a['price'].compareTo(b['price']);
  });

  // Afficher les trois premiers produits.
  for (var produit in catalogueTrie.take(3)) {
    print(
      "${produit['title']} : "
      "${produit['price'].toStringAsFixed(2)} €",
    );
  }
}
