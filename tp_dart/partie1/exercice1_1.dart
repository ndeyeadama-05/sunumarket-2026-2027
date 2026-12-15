void main() {
  String titre = "Fjallraven Backpack";
  double prix = 109.95;
  int stock = 12;
  bool enPromo = true;

  print("$titre : $prix € ($stock en stock)");

  //Fjallraven Backpack : 109.95 € (12 en stock)

  print('\n--- Exercice 1.3 ---');
  const String nomApp = 'SunuMarket';
  const double tauxFcfa = 655.957;
  final DateTime dateCommande = DateTime.now();

  /* Ici, nomApp et tauxFcfa doivent être connus dés le commencement du programme et ne changeront pas, tandis que dateCommende
  dois être connu pendant l'exécution du programme et c'est variable 
  */
  print("Nom: $nomApp, Prix: $tauxFcfa Fcfa, Date: $dateCommande");

  print('\n--- Exercice 1.4 ---');
  double Prix = 109.95;
  const double TauxFcfa = 655.957;

  int prixEnFcfa = (Prix * TauxFcfa).round();

  print('Prix : $Prix € soit $prixEnFcfa FCFA');


  print('\n--- Exercice 1.5 ---');
  String Title = 'Fjallraven Backpack';
  double price = 109.95;
  int Stock = 12;
  bool EnPromo = true;

  print('''
==== SunuMarket ====
$Title
Prix : $price €
En promo : $EnPromo
====================
''');
}
