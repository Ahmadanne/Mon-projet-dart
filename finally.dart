int calculerTotal(int prix, int quantite) {
  if (prix <= 0) {
    throw Exception("Prix invalide");
  }
  if (prix > 1000000) {
    throw Exception("Prix trop élevé!");
  }
  if (quantite <= 0) {
    throw Exception("Quantité invalide");
  }
  if (quantite > 100) {
    throw Exception("Quantité trop élevé");
  }
  return prix * quantite;
}

void main() {
  try {
    int total = calculerTotal(2000, 3);
    print("Total : $total");
  } catch (e) {
    print("Erreur : $e");
  } finally {
    print("Fin du traitement de la vente.");
  }
}
