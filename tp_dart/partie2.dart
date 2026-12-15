void main() {
  print('--- Exercice 2.1 ---');
  //Déclarez String? description; (sans valeur)
  String? description;

  //affichez la longueur de la description avec l'opérateur ?.
  // ?. permet d'accéder à length seulement si description n'est pas null
  print('Longueur de la description sans valeur : ${description?.length}');

  //affichez la description, ou "Pas de description" si elle est nulle, avec l'opérateur ??
  // description null => valeur de remplacement donnée
  print('La Description : ${description ?? 'Pas de description'}');

  // donnez ensuite une valeur à description et relancez pour voir la différence
  description = 'Sac à dos de randonnée';
  print('\n');
  // description pas null => valeur de remplacement pas donnée
  print('Longueur de la description avec valeur: ${description?.length}');
  print('La Description : ${description ?? 'Pas de description'}');






  print('\n--- Exercice 2.2 ---');
  //Déclarez double? note;
  double? note;

  //Affichez "Note : 4.5/5" si la note existe, sinon "Pas encore noté", sans utiliser de if (pensez au ternaire).
  //Testez avec note = null puis note = 4.5

  String resultatNote = note == null ? 'Pas encore noté' : 'Note : ${note}/5';
  print('Note existe pas -> ${resultatNote}');

  note = 4.5;
  resultatNote = note == null ? 'Pas encore noté' : 'Note : ${note}/5';
  print('Note existe -> ${resultatNote}');






  print('\n--- Exercice 2.3 ---');
  String? descriptions;
  descriptions = 'Bonjour';
  print(descriptions!.length);

  /*- description!.length force Dart à considérer que description n'est pas null, si description = null le programme provoque une erreur à l'exécution
    - On utilise ! uniquement lorsqu'on est certain que la variable contient une valeur différente de null
   */
}
