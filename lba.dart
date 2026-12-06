void main() {
  List<String> produits = [
    "Assiette",
    "Verre",
    "Casserole",
    "Four",
    "Air fryer",
  ];
  produits.add("Micro-ondes");
  produits.add("Blender");
  produits.add("Réfrigérateur");
  produits.add("Télévision");
  produits.sort();
  produits.remove("Verre");
  produits.remove("Blender");
  produits.removeAt(2);
  if (produits.isNotEmpty) {
    print("Produits disponile");
  } else {
    print("Produit indisponible");
  }
  if (produits.contains("Casserole")) {
    print("Casserole disponible");
  } else {
    print("produit  indisponible ");
  }
  if (produits.contains("Télévision")) {
    print("Télévision disponible");
  } else {
    print("Télévision indisponible");
  }
  print("=== Nouveaux produits ===");
  for (String produit in produits) {
    print("Produit disponible : $produit");
  }
  print("Nombre total de produits : ${produits.length}");
}
