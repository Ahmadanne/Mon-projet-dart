void main() {
  Map<String, int> produit = {"prix": 45000, "stock": 8, "garantie": 2};
  produit["prix"] = 50000;
  produit["stock"] = 15;
  produit["capacite"] = 50;
  print(produit);
  print("Prix : ${produit["prix"]} FCFA");
  print("Stock : ${produit["stock"]}");
  print("Garantie : ${produit["garantie"]}");
  print("Capacité : ${produit["capacite"]}");
  print(produit.containsKey("prix"));
  print(produit.containsKey("couleur"));
  print(produit.containsValue(50000));
  print(produit.containsValue(10000));
  if (produit.containsKey("couleur")) {
    print("Couleur existe");
  } else {
    print("Couleur n'existe pas");
  }
  produit.remove("garantie");
  print(produit.containsKey("garantie"));
  print("Cles : ${produit.keys}");
  print("Valeur :  ${produit.values}");
  print(produit);
  for (String produit1 in produit.keys) {
    print("Cles : $produit1");
  }
  for (int produit2 in produit.values) {
    print("Valeur : $produit2");
  }
  for (MapEntry<String, int> produit3 in produit.entries) {
    print("Cles et Valeurs : ${produit3.key} ${produit3.value}");
  }
}
