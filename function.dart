void afficherBienvenue() {
  print("Bienvenue chez Laoubia Boutique !");
}

void presenterClient(String nom, int age) {
  print("Nom client $nom Âge $age ans");
}

int addition(int a, int b) {
  return a + b;
}

int calculerTotal(int prix, int quantite) {
  return prix * quantite;
}

//Les paramètres nommés.
void creerProduit({required String nom, required int prix, int stock = 0}) {
  print("Nom : $nom");
  print("Prix : $prix");
  print("Stock : $stock");
}

void enregistrerVente({
  required String nom,
  required int quantite,
  int remise = 0,
}) {
  print("Nom : $nom\nQuantité : $quantite\nRemise $remise %");
  if (remise > 0) {
    print("Remise apliquer.");
  } else {
    print("Aucune remise.");
  }
}

int calculerMontantFinal(int total, int reduction) {
  return total - reduction;
}

void main() {
  creerProduit(nom: "Four", prix: 25000, stock: 15);
  enregistrerVente(nom: "Blender", quantite: 2,remise: 10);
  afficherBienvenue();
  afficherBienvenue();
  afficherBienvenue();
  presenterClient("Amadou", 24);
  print(addition(15000, 5000));
  int total = calculerTotal(2500, 4);
  int montantFinal = calculerMontantFinal(total, 2000);
  print("Montant final : $montantFinal");
}
