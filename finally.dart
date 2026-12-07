int calculerTotal(int prix, int quantite) {
  if (prix <= 0) {
    throw Exception("Prix invalide");
  }
  if (quantite <= 0) {
    throw Exception("Quantité invalide");
  }
  return prix * quantite;
}

void main() {
  try {
    int total = calculerTotal(50000, 3);
    print("Total : $total");
  } catch (e) {
    print("Erreur : $e");
  } finally {
    print("Fin du traitement de la vente.");
  }
}
