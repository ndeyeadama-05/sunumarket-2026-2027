
final List<Map<String, dynamic>> catalogue = [
  {
    'id': 1,
    'title': 'Fjallraven Backpack',
    'price': 109.95,
    'category': "men's clothing",
    'rating': 3.9
  },
  {
    'id': 2,
    'title': 'Mens Casual T-Shirt',
    'price': 22.3,
    'category': "men's clothing",
    'rating': 4.1
  },
  {
    'id': 3,
    'title': 'Mens Cotton Jacket',
    'price': 55.99,
    'category': "men's clothing",
    'rating': 4.7
  },
  {
    'id': 4,
    'title': 'Gold Dragon Bracelet',
    'price': 695.0,
    'category': 'jewelery',
    'rating': 4.6
  },
  {
    'id': 5,
    'title': 'WD 2TB External Hard Drive',
    'price': 64.0,
    'category': 'electronics',
    'rating': 3.3
  },
  {
    'id': 6,
    'title': 'SanDisk SSD 1TB',
    'price': 109.0,
    'category': 'electronics',
    'rating': 2.9
  },
];

void main() {


  print('--- Exercice 3.1 ---');
  //Créez la list suivante 
  List<String> categories = [
    'electronics',
    'jewelery',
    "men's clothing",
    "women's clothing"
  ];

  //affichez le nombre de catégories (propriété length), la première et la dernière ;
  print('Nombre de catégories : ${categories.length}');
  print('Première catégorie : ${categories.first}');
  print('Dernière catégorie : ${categories.last}');
  
  //ajoutez la catégorie "alimentation" ;
  categories.add('alimentation');
  
  //vérifiez si la liste contient "jewelery" ;
  print('Contient jewelery : ${categories.contains('jewelery')}');


  //supprimez "women's clothing" et affichez la liste finale.
  categories.remove("women's clothing");
  print('Liste finale : $categories');







  print('\n--- Exercice 3.2 ---');
  //Recopiez le premier produit du catalogue dans une variable Map<String, dynamic> produit 
  Map<String, dynamic> produit = Map.from(catalogue.first);

  //affichez son titre et son prix en accédant aux clés;
  print('Titre : ${produit['title']}');
  print('Prix : ${produit['price']}');

  //passez son prix à 99.95 et une clé stock avec la valeur 12; 
  produit['price'] = 99.95;
  produit['stock'] = 12;

  //vérifiez si la clé description existe (parcourez la containsKey) 
  print('Description existe : ${produit.containsKey('description')}');

   //parcourez la map et affichez chaque paire sous la forme cle -> valeur 
  produit.forEach((cle, valeur) {
          print('$cle -> $valeur');
  });







  print('\n--- Exercice 3.3 ---');
  //Avec une boucle sur catalogue , affichez 
  for (int i = 0; i < catalogue.length; i++) {
    String titre = catalogue[i]['title'];
    double prix = catalogue[i]['price'];

    print('${i + 1}. $titre : ${prix.toStringAsFixed(2)} €');
  }

  






  print('\n--- Exercice 3.4 ---');
  
  //Nous recevons deux nouveautés :
  final nouveautes = [
    {
      'id': 7,
      'title': 'Rain Jacket Women',
      'price': 39.99,
      'category': "women's clothing",
      'rating': 3.8
    },
    {
      'id': 8,
      'title': 'Silver Ring',
      'price': 10.99,
      'category': 'jewelery',
      'rating': 3.0
    },
  ];

  //Créez catalogueComplet qui contient d'abord les nouveautés puis le catalogue, avec l'opérateur ... , 
  //sans modifier les listes d'origine. Affichez sa taille (8 attendu).
  final catalogueComplet = [
    ...nouveautes,
    ...catalogue,
  ];

  print('Taille du catalogue complet : ${catalogueComplet.length}');
}
