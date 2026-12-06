int calculerQuantiteTotale(Map<String, int> quantitesVendues) {
  int totalVendu = 0;
  for (MapEntry<String, int> quantitesVendue in quantitesVendues.entries) {
    totalVendu += quantitesVendue.value;
  }
  return totalVendu;
}

String trouverProduitPlusVendu(Map<String, int> quantitesVendues) {
  int quantiteMax = 0;
  String produitMax = "";
  if (quantitesVendues.isEmpty) {
    return "Aucune vente";
  }
  for (MapEntry<String, int> quantitesVendue in quantitesVendues.entries) {
    if (quantitesVendue.value > quantiteMax) {
      quantiteMax = quantitesVendue.value;
      produitMax = quantitesVendue.key;
    }
  }
  if (quantiteMax == 0) {
    return "Aucune vente";
  }
  return produitMax;
}

void afficherBilanVentes(Map<String, int> quantitesVendues) {
  int resultat = calculerQuantiteTotale(quantitesVendues);
  String meilleurProduit = trouverProduitPlusVendu(quantitesVendues);
  print("Produit le plus vendue : $meilleurProduit");
  print("Quantité total de produit: $resultat");
}

bool enregistrerVente(
  String nomProduit,
  int quantite,
  Map<String, Map<String, int>> informationsProduits,
  List<Map<String, dynamic>> historiqueVentes,
  Map<String, int> quantitesVendues,
) {
  if (quantite <= 0) {
    print("Quantité invalide");
    return false;
  }
  if (!informationsProduits.containsKey(nomProduit)) {
    print("Produit introuvable");
    return false;
  }
  int stock = informationsProduits[nomProduit]?["stock"] ?? 0;
  if (stock < quantite) {
    print("Stock insuffisant.");
    return false;
  }
  int prix = informationsProduits[nomProduit]?["prix"] ?? 0;
  int montant = prix * quantite;
  stock -= quantite;
  informationsProduits[nomProduit]?["stock"] = stock;
  historiqueVentes.add({
    "produit": nomProduit,
    "quantite": quantite,
    "prix": prix,
    "montant": montant,
  });
  quantitesVendues[nomProduit] = (quantitesVendues[nomProduit] ?? 0) + quantite;
  return true;
}

int calculerChiffreAffairesProduit(
  String nomRecherche,
  List<Map<String, dynamic>> historiqueVentes,
) {
  int chiffreAffairesProduit = 0;
  for (Map<String, dynamic> vente in historiqueVentes) {
    if (vente["produit"] == nomRecherche) {
      chiffreAffairesProduit += vente["montant"] as int;
    }
  }
  return chiffreAffairesProduit;
}

int compterVentesProduit(
  String nomRecherche,
  List<Map<String, dynamic>> historiqueVentes,
) {
  int compteur = 0;
  for (Map<String, dynamic> vente in historiqueVentes) {
    if (vente["produit"] == nomRecherche) {
      compteur++;
    }
  }
  return compteur;
}

int calculerQuantiteProduit(
  String nomRecherche,
  List<Map<String, dynamic>> historiqueVentes,
) {
  int totalQuantite = 0;
  for (Map<String, dynamic> vente in historiqueVentes) {
    if (vente["produit"] == nomRecherche) {
      totalQuantite += vente["quantite"] as int;
    }
  }
  return totalQuantite;
}

Map<String, int> obtenirStatistiquesProduit(
  String nomRecherche,
  List<Map<String, dynamic>> historiqueVentes,
) {
  int transactions = 0;
  int quantite = 0;
  int chiffreAffaires = 0;
  for (Map<String, dynamic> vente in historiqueVentes) {
    if (vente["produit"] == nomRecherche) {
      transactions++;
      quantite += vente["quantite"] as int;
      chiffreAffaires += vente["montant"] as int;
    }
  }
  return {
    "transactions": transactions,
    "quantite": quantite,
    "chiffreAffaires": chiffreAffaires,
  };
}

void afficherStatistiquesProduit(
  String nomRecherche,
  List<Map<String, dynamic>> historiqueVentes,
) {
  Map<String, int> statistiques = obtenirStatistiquesProduit(
    nomRecherche,
    historiqueVentes,
  );
  if (statistiques["transactions"] == 0) {
    print("Aucune vente enregistrée pour ce produit.");
  } else {
    print("===== STATISTIQUES : $nomRecherche =====");
    print("Transactions : ${statistiques["transactions"]}");
    print("Quantité : ${statistiques["quantite"]}");
    print("Chiffre affaires : ${statistiques["chiffreAffaires"]}");
  }
}

double calculerPourcentageCommercial(
  int chiffreAffairesProduit,
  int chiffreAffairesTotal,
) {
  if (chiffreAffairesTotal == 0) {
    return 0;
  } else {
    return (chiffreAffairesProduit / chiffreAffairesTotal) * 100;
  }
}

void main() {
  List<String> nomsProduits = [
    "Four",
    "Blender",
    "Air fryer",
    "Réfrigérateur",
    "Micro-ondes",
  ];
  Set<String> categories = {
    "Vaisselle",
    "Électroménager",
    "Décoration",
    "Vaisselle",
  };
  print("Produit : $nomsProduits");
  print("Catégorie : $categories");
  Map<String, Map<String, int>> informationsProduits = {
    nomsProduits[0]: {"prix": 85000, "stock": 12},
    nomsProduits[1]: {"prix": 35000, "stock": 8},
    nomsProduits[2]: {"prix": 65000, "stock": 5},
    nomsProduits[3]: {"prix": 250000, "stock": 3},
    nomsProduits[4]: {"prix": 70000, "stock": 20},
  };
  List<Map<String, dynamic>> historiqueVentes = [];
  Map<String, int> quantitesVendues = {};
  informationsProduits["Four"]?["prix"] = 95000;
  informationsProduits["Blender"]?["stock"] = 15;
  informationsProduits["Micro-ondes"]?["prix"] = 75000;

  //   Ton prochain défi :
  // Définir une quantité vendue de 2.
  // Récupérer le stock actuel du four.
  // Soustraire les 2 unités vendues du stock.
  // Calculer le montant de la vente.
  // Afficher le nouveau stock et le montant à payer.
  // int stock = 2;

  // int stockB = 3;
  // int stockb = informationsProduits["Blender"]?["stock"] ?? 0;
  // int prixB = informationsProduits["Blender"]?["prix"] ?? 0;
  // int prix = informationsProduits["Four"]?["prix"] ?? 0;
  // if (stockF >= stock) {
  //   stockF -= stock;

  //   historiqueVentes.add({
  //     "produit": "Four",
  //     "quantite": stock,
  //     "prix": prix,
  //     "montant": montant,
  //   });

  //   print("Prix d'un four : $prix");
  //   print("Quantité vendue : $stock");
  //   print("Montant à payé : $montant");
  //   print("Nouveau stock : ${informationsProduits[nomProduit]?["stock"]}");
  // } else {
  //   print("Stock insuffisant. Impossible d'effectuer cette vente. ");
  // }
  // if (stockb >= stockB) {
  //   stockb -= stockB;
  //   int montantb = prixB * stockB;
  //   informationsProduits["Blender"]?["stock"] = stockb;
  //   historiqueVentes.add({
  //     "produit": "Blender",
  //     "quantite": stockB,
  //     "prix": prixB,
  //     "montant": montantb,
  //   });
  // } else {
  //   print("Stock insuffisant. Impossible d'effectuer cette vente. ");
  // }
  // quantitesVendues["Air fryer"] = 4;
  // quantitesVendues["Four"] = stock;
  // quantitesVendues["Blender"] = stockB;

  // // quantitesVendues["Blender"] =
  //(quantitesVendues["Blender"] ?? 0) + 3;
  String nomProduit = "Four";
  bool resultat = enregistrerVente(
    nomProduit,
    2,
    informationsProduits,
    historiqueVentes,
    quantitesVendues,
  );
  if (resultat) {
    print("Vente effectuée avec succès.");
  } else {
    print("La vente a échoué.");
  }
  enregistrerVente(
    "Blender",
    3,
    informationsProduits,
    historiqueVentes,
    quantitesVendues,
  );
  enregistrerVente(
    "Air fryer",
    1,
    informationsProduits,
    historiqueVentes,
    quantitesVendues,
  );

  enregistrerVente(
    "Four",
    2,
    informationsProduits,
    historiqueVentes,
    quantitesVendues,
  );
  double pourcentage = calculerPourcentageCommercial(
  300000,
  1000000,
);

print("Contribution du Four : $pourcentage %");
  afficherStatistiquesProduit("Four", historiqueVentes);

  int resultat3 = compterVentesProduit("Four", historiqueVentes);
  print(resultat3);
  int chiffreAffaires = 0;
  int nombreVentes = historiqueVentes.length;
  double montantMoyen = 0;
  for (Map<String, dynamic> historiqueVente in historiqueVentes) {
    int montantC = historiqueVente["montant"] ?? 0;
    chiffreAffaires += montantC;
    print(montantC);
    String produit = historiqueVente["produit"];
    int quantite = historiqueVente["quantite"];
    int prix = historiqueVente["prix"];
    print("Produit : $produit");
    print("Quantité : $quantite");
    print("Prix : $prix");
  }

  if (nombreVentes == 0) {
    print("Aucun vente pour l'instant ");
  } else {
    montantMoyen = chiffreAffaires / nombreVentes;
    print("Montant moyen : $montantMoyen");
  }
  print("Chiffre d'affaire $chiffreAffaires ");
  print(historiqueVentes);
  print("------------------------");
  print("Four prix : ${informationsProduits["Four"]?["prix"]}");
  print("Blender stock : ${informationsProduits["Blender"]?["stock"]}");
  print("Micro-ondes prix : ${informationsProduits["Micro-ondes"]?["prix"]}");

  // if (informationsProduits.containsKey("Blender")) {
  //   print(
  //     "Blender : Prix :${informationsProduits["Blender"]?["prix"]} Stock : ${informationsProduits["Blender"]?["stock"]}",
  //   );
  // } else {
  //   print("Produit indisponible");
  // }
  // if (informationsProduits.containsKey("Télévision")) {
  //   print("Télévision disponible");
  // } else {
  //   print("Télévision indisponible");
  // }
  // int valeurTotaleStock = 0;
  // for (MapEntry<String, Map<String, int>> p in informationsProduits.entries) {
  //   int prix = p.value["prix"] ?? 0;
  //   int stock = p.value["stock"] ?? 0;
  //   int valeurProduit = prix * stock;
  //   valeurTotaleStock += valeurProduit;
  //   print("${p.key} $valeurProduit");
  // }
  // print("Valeur Total :$valeurTotaleStock");
  // print("Informations produit : $informationsProduits");
  //   Map<String, Map<String, int>> produits = {
  //     "four": {"prix": 85000, "stock": 12},
  //     "blender": {"prix": 35000, "stock": 8},
  //     "Air fryer": {"prix": 65000, "stock": 5},
  //     "réfrigérateur": {"prix": 250000, "stock": 3},
  //   };
  //   produits["four"]?["prix"] = 90000;
  //   produits.addAll({
  //     "Micro-ondes": {"prix": 70000, "stock": 20},
  //   });
  //   produits["Micro-ondes"]?["prix"] = 80000;
  //   print(
  //     "Micro-ondes : ${produits["Micro-ondes"]?["prix"]} stock : ${produits["Micro-ondes"]?["stock"]}",
  //   );
  //   print("Blender : ${produits["blender"]?["prix"]}");
  //   produits["Air fryer"]?["stock"] = 10;
  //   print("réfrigérateur : ${produits["réfrigérateur"]?["prix"]}");
  //   print("réfrigérateur : ${produits["réfrigérateur"]?["stock"]}");
  //   produits.remove("blender");
  //   produits["four"]?.remove("stock");
  //   for (MapEntry<String, Map<String, int>> element in produits.entries) {
  //     print(
  //       "prouduit ${element.key} : prix ${element.value["prix"]} stock : ${element.value["stock"] ?? "pas de stock disponible"}",
  //     );
  //   }
  //   print(produits);
}
