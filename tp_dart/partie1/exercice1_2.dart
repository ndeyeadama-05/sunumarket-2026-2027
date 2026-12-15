void main() {
  var titre = "Fjallraven Backpack";
  var prix = 109.95;
  var stock = 12;
  var enPromo = true;
  
   // prix = 'cher';
  /*Ici, prix est de type double, puis qu'avec var, Dart déduit automatiquement le type
   de la variable à partir de sa valeur initiale, si on écrit prix = 'cher', une erreur de type se produit,
   car 'cher' est une String et non un double.
  */
  print("$titre : $prix € ($stock en stock)");
}
