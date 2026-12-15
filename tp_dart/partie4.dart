final List<Map<String, dynamic>> catalogue = [
  {
    'id': 1,
    'title': 'Fjallraven Backpack',
    'price': 109.95,
    'category': "men's clothing",
    'rating': 3.9,
  },
  {
    'id': 2,
    'title': 'Mens Casual T-Shirt',
    'price': 22.3,
    'category': "men's clothing",
    'rating': 4.1,
  },
  {
    'id': 3,
    'title': 'Mens Cotton Jacket',
    'price': 55.99,
    'category': "men's clothing",
    'rating': 4.7,
  },
  {
    'id': 4,
    'title': 'Gold Dragon Bracelet',
    'price': 695.0,
    'category': 'jewelery',
    'rating': 4.6,
  },
  {
    'id': 5,
    'title': 'WD 2TB External Hard Drive',
    'price': 64.0,
    'category': 'electronics',
    'rating': 3.3,
  },
  {
    'id': 6,
    'title': 'SanDisk SSD 1TB',
    'price': 109.0,
    'category': 'electronics',
    'rating': 2.9,
  },
];

// EXERCICE 4.1 : Total d'une ligne de panier
//Écrivez double totalLigne(double prix, int quantite) qui retourne le prix multiplié par la quantité
double totalLigne(double prix, int quantite) {
  return prix * quantite;
}

// EXERCICE 4.2 : Fonction fléchée

int convertirEnFcfa(double prixEuros) => (prixEuros * 655.957).round();

// EXERCICE 4.3 : Paramètres nommés avec valeur par défaut

String formaterPrix(double montant, {String devise = '€', int decimales = 2}) {
  return '${montant.toStringAsFixed(decimales)} $devise';
}

// EXERCICE 4.4 : Le mot-clé required

double appliquerRemise({required double prix, double pourcentage = 10}) {
  return prix - (prix * pourcentage / 100);
}

// EXERCICE 4.5 : Paramètre positionnel optionnel

String messageBienvenue(String prenom, [String? ville]) {
  /* if (ville == null) {
    return 'Bienvenue sur SunuMarket, $prenom !';
  } else {
    return 'Bienvenue sur SunuMarket, $prenom de $ville !';
  }
  */
 String Messbienvenue = ville == null ? 'Bienvenue sur SunuMarket, $prenom !' : 'Bienvenue sur SunuMarket, $prenom de $ville !';
  return Messbienvenue;

}

// EXERCICE 4.6 : Fonction de filtre

List<Map<String, dynamic>> filtrer(List<Map<String, dynamic>> produits,bool Function(Map<String, dynamic>) critere,) {
  return produits.where(critere).toList();
}

void main() {

  print('--- Exercice 4.1 ---');
  // retourne le prix multiplié par la quantité.Testez avec 3 t-shirts à 22.3 €.
  double total = totalLigne(22.3, 3);
  print('Total : ${total.toStringAsFixed(2)} €');



  print('\n--- Exercice 4.2 ---');
  //Fonction fléchée prend un prix en euros et retourne le prix en FCFA. Testez avec 109.95 €.
  print('109.95 € = ${convertirEnFcfa(109.95)} FCFA');



  print('\n--- Exercice 4.3 ---');
  //Formatage prix
  print(formaterPrix(22.3));
  print(formaterPrix(14628, devise: 'FCFA', decimales: 0));



  print('\n--- Exercice 4.4 ---');
  print(formaterPrix(appliquerRemise(prix: 64.0)));
  print(formaterPrix(appliquerRemise(prix: 55.99, pourcentage: 20)));
  // appliquerRemise() sans argument provoque une erreur car le paramètre prix est obligatoire à cause du mot-clé required



  print('\n--- Exercice 4.5 ---');
  print(messageBienvenue('Awa'));
  print(messageBienvenue('Awa', 'Thiès'));



  print('\n--- Exercice 4.6 ---');
  // where : récupérer les produits dont le prix est inférieur à 100 €
  final produitsMoins100 = catalogue.where((produit) {
    return produit['price'] < 100;
  });

  print('Produits à moins de 100 € :');

  produitsMoins100.forEach((produit) {
    print(produit['title']);
  });

  // map : récupérer les titres en majuscules.
  final titresMajuscules = catalogue.map((produit) {
    return produit['title'].toUpperCase();
  }).toList();

  print('\nTitres en majuscules :');
  print(titresMajuscules);

  // fold : calculer la somme des prix.
  double valeurTotale = catalogue.fold(0.0, (somme, produit) {
    return somme + produit['price'];
  });

  double prixMoyen = valeurTotale / catalogue.length;

  print('\nValeur totale : ${valeurTotale.toStringAsFixed(2)} €');
  print('Prix moyen : ${prixMoyen.toStringAsFixed(2)} €');

  // Utilisation de notre fonction filtrer pour la catégorie electronics.
  final produitsElectronics = filtrer(catalogue, (produit) {
    return produit['category'] == 'electronics';
  });

  print('\nProduits de la catégorie electronics :');
  produitsElectronics.forEach((produit) {
    print(produit['title']);
  });

  // Utilisation de filtrer pour les notes supérieures ou égales à 4.
  final produitsBienNotes = filtrer(catalogue, (produit) {
    return produit['rating'] >= 4;
  });

  print('\nProduits avec une note supérieure ou égale à 4 :');
  produitsBienNotes.forEach((produit) {
    print(produit['title']);
  });
}
