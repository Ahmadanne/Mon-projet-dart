int effectuerVente(int stock, int quantite) {
  int nouveauStock = 0;

  if (quantite <= 0) {
    throw Exception("Quantité invalide");
  } else if (quantite > stock) {
    throw Exception("Stock insuffisant");
  } else {
    nouveauStock = stock - quantite;
  }

  return nouveauStock;
}

void main() {
  try{
  int stockRestant = effectuerVente(10, -5);
  print(stockRestant);
  }catch (e) {
    print("Erreur détectée : $e");
  }
}
