void main() {
  List<String> produits = [
    "Assiette",
    "Verre",
    "Assiette",
    "Caraf",
    "Verre",
    "Machine a laver",
    "Four",
    "Four",
  ];
  print(produits);
  print("Nombre dz produit : ${produits.length}");
  Set<String> produitUnique = produits.toSet();
  produitUnique.add("Réfrigérateur");
  produitUnique.add("Vaisselle");
  print("Nombre d'élément de set : ${produitUnique.length}");
  print(produitUnique);
  List<String> produit = produitUnique.toList();
  print(produit);

  //   Set<String> categories = {
  //     "Vaisselle",
  //     "Électroménager",
  //     "Decoration",
  //     "Vaisselle",
  //     "Électroménager",
  //   };
  //   print(categories);
  //   print(categories.contains("Vaisselle"));
  //   if (categories.contains("Jardinage")) {
  //     print("Jardinage exite");
  //   } else {
  //     print("Jardinage n'exite pas");
  //   }
  //   categories.add("Jardinage");
  //   print("Jardinage ajouter : ${categories.contains("Jardinage")}");

  //   categories.add("Mobilier");
  //   categories.add("Vaisselle");
  //   print(categories);
}
