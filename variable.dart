void main() {
  //Présentations.
  String nom = "Amadou";
  String prenom = "Anne";
  int age = 24;
  bool estConnecte = true;
  print("-------- Présentation --------");
  print(
    "Je m'appelle $nom $prenom et j'ai $age ans.\nConnecté : $estConnecte\nJ'étudie l'ingénierie logicielle.\nJe veux devenir développeur logiciel.",
  );
  //Calcul des produits.
  print("---------- Produits -----------");
  int produit1 = 5000;
  int produit2 = 7500;
  int produit3 = 10000;
  int total = produit1 + produit2 + produit3;
  print("Produit 1 : $produit1");
  print("Produit 2 : $produit2");
  print("Produit 3 : $produit3");
  print("Tolat : $total\n--------------------");
  //Facture avec réduction.
  print("\n--------- Facture -------------");
  int assiette = 2500;
  int verre = 1500;
  int casserole = 8000;
  int total2 = assiette + verre + casserole;
  int reduction = 2000;
  int montantFinal1 = total2 - reduction;
  print(
    "Assiette : $assiette\nVerre : $verre\nCasserole : $casserole\nTotal : $total2\nReduction : $reduction\nMontant final : $montantFinal1",
  );
  print("--------------------------");
  print("Montant final : $montantFinal1");
  //Calcul par Quantité.
  print("------------ Assiettes -------------");
  int prixAssiette = 2500;
  int quantite = 3;
  int total3 = prixAssiette * quantite;
  print(
    "Prix assiette : $prixAssiette\nQuantités : $quantite\nTotal : $total3",
  );
  //Commande complet.
  print("\n--------- Commande ---------");
  int assiettes = 2500 * 4;
  int verres = 1500 * 2;
  int casserole2 = 8000;
  int totalCmd = assiettes + verres + casserole2;
  int reduction2 = 3000;
  int montantFinal = totalCmd - reduction2;
  print(
    "Total assiettes : $assiettes\nTotal verres : $verres\nTotal casserole : $casserole2\nCommandes : $totalCmd\nRéduction : $reduction2",
  );
  print("-----------------------");
  print("Montant final de commande : $montantFinal");
}
