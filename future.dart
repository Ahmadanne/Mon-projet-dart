import 'dart:async';

Future<int> obtenirPrix() async {
  await Future.delayed(Duration(seconds: 2));
  return 85000;
}

Future<int> obtenirStock() async {
  await Future.delayed(Duration(seconds: 3));
  return 15;
}

Future<int> obtenirGarantie() async {
  await Future.delayed(Duration(seconds: 4));
  return 2;
}

Future<void> main() async {
  print("Chargement du stock...");
  try {
    List<int> resultats = await Future.wait([
      obtenirPrix(),
      obtenirStock(),
      obtenirGarantie(),
    ]);
  int prix = resultats[0];
  int stock = resultats[1];
  int garantie = resultats[2];
  print("prix :$prix");
  print("Stock disponible : $stock");
  print("Garantie : $garantie");
  } catch (e) {
    print("Erreur lors du chargement : $e");
  }
}
