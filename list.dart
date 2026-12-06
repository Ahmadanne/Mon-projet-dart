void main() {
  List<String> produits = ["Verre", "Casserole", "Four"];
  print("Produits : $produits");

  List<String> liste = ["Assiette", "Verre"];
  liste.add("Casserole ");
  liste.remove("Verre");
  print("Liste : $liste");
  List<String> produits2 = ["Air fryer", "Four", "bol", "Caraf", "thermos"];
  for (int i = 0; i < produits2.length; i++) {
    print(produits2[i]);
  }
  List<int> prix = [2500, 1500, 8000, 4000];
  int total = 0;
  for (int i = 0; i < prix.length; i++) {
    total = total + prix[i];
  }
  print("Total : $total");

  List<String> produits3 = ["Assiette", "Verre", "Casserole", "Four", "Bol"];

  // Ton travail commence ici
  print(produits3);
  produits3.removeAt(2);
  print(produits3);
  print(produits3.length);
  List<String> produit4 = ["Assiette", "Verre", "Casserole"];
  print(produit4);
  produit4.add("Four");
  produit4.add("Air fryer");
  print(produit4);
  print(produit4.length);
  List<String> produit5 = ["Assiette", "Verre", "Casserole"];
  print(produit5);
  produit5.insert(0, "Four");
  produit5.insert(1, "Air fryer");
  print(produit5);
  print(produit5.length);
  List<String> produit6 = ["Four", "Assiette", "Bol", "Casserole"];
  print(produit6);
  produit6.sort();
  print(produit6);
  List<int> prix1 = [8000, 1500, 5000, 2500];
  prix1.sort();
  print(prix1);
  List<String> produits7 = [
    "Assiette",
    "Verre",
    "Casserole",
    "Four",
    "Air fryer",
  ];
  for (String produit in produits7) {
    print("Produit disponible : $produit");
  }
  List<String> produits8 = [
    "Assiette",
    "Verre",
    "Casserole",
    "Four",
    "Air fryer",
  ];
  print(produits8);
  produits8.clear();
  print(produits8);
  print(produits8.isEmpty);
}
