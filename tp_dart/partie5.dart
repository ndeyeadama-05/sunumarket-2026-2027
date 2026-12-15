
final List<Map<String, dynamic>> catalogue = [
  {'id': 1, 'title': 'Fjallraven Backpack', 'price': 109.95, 'category': "men's clothing", 'rating': 3.9},
  {'id': 2, 'title': 'Mens Casual T-Shirt', 'price': 22.3, 'category': "men's clothing", 'rating': 4.1},
  {'id': 3, 'title': 'Mens Cotton Jacket', 'price': 55.99, 'category': "men's clothing", 'rating': 4.7},
  {'id': 4, 'title': 'Gold Dragon Bracelet', 'price': 695.0, 'category': 'jewelery', 'rating': 4.6},
  {'id': 5, 'title': 'WD 2TB External Hard Drive', 'price': 64.0, 'category': 'electronics', 'rating': 3.3},
  {'id': 6, 'title': 'SanDisk SSD 1TB', 'price': 109.0, 'category': 'electronics', 'rating': 2.9},
];

// EXERCICE 5.1 : Badge de prix

String badgePrix(double prix) {
 /* if (prix < 20) {
    return 'Petit prix';
  } else if (prix < 100) {
    return 'Prix moyen';
  } else {
    return 'Premium';
  }
  */

  String badgePrix2 = prix < 20 ? 'Petit prix' : prix < 100 ? 'Prix moyen' : 'Premium';
  return badgePrix2;
}

// EXERCICE 5.2 : Frais de livraison

double fraisLivraison(double totalPanier) =>
    totalPanier >= 50 ? 0 : 5;

// EXERCICE 5.4 : Codes promo

double reductionPromo(String code, double sousTotal) {
  switch (code) {
    case 'BIENVENUE':
      return sousTotal * 0.10;

    case 'TABASKI':
      return sousTotal * 0.20;

    case 'SUNU5':
      return 5.0;

    default:
      print('Code promo invalide');
      return 0.0;
  }
}

void main() {

  print('--- Exercice 5.1 ---');
  //"Petit prix" si le prix est inférieur à 20 €,"Prix moyen" s'il est inférieur à 100 €,"Premium" sinon


  for (var produit in catalogue) {
    print(
      '${produit['title']} : ${badgePrix(produit['price'])}',
    );
  }


 

  print('\n--- Exercice 5.2 ---');
  //
  print('Pour 30 € : ${fraisLivraison(30)} €');
  print('Pour 120 € : ${fraisLivraison(120)} €');

  // EXERCICE 5.3 : Les boucles

  print('\n--- Exercice 5.3 ---');

  // Boucle for classique avec index.
  print('Catalogue numéroté :');

  for (int i = 0; i < catalogue.length; i++) {
    print('${i + 1}. ${catalogue[i]['title']}');
  }

  // Boucle for-in pour compter les produits bien notés.
  int nombreProduitsBienNotes = 0;

  for (var produit in catalogue) {
    if (produit['rating'] >= 4) {
      nombreProduitsBienNotes++;
    }
  }

  print(
    'Produits avec une note >= 4 : $nombreProduitsBienNotes',
  );

  // Boucle while pour gérer le stock.
  int stock = 5;
  int numeroAchat = 1;

  print('\nGestion du stock :');

  while (stock >= 2) {
    stock = stock - 2;

    print('Après l achat $numeroAchat : $stock en stock');

    numeroAchat++;
  }

  print('Rupture de stock');

  // EXERCICE 5.4 : Les codes promo

  print('\n--- Exercice 5.4 ---');

  print(
    'Réduction BIENVENUE : ${reductionPromo('BIENVENUE', 100)} €',
  );

  print(
    'Réduction TABASKI : ${reductionPromo('TABASKI', 100)} €',
  );

  print(
    'Réduction SUNU5 : ${reductionPromo('SUNU5', 100)} €',
  );

  print(
    'Réduction INCONNU : ${reductionPromo('INCONNU', 100)} €',
  );
}
