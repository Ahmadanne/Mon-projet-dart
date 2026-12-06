void main() {
  final List<Map<String, dynamic>> ventes = [
    {"articles": "Riz", "prix": 5000, "quantite": 2},
    {"articles": "Farine", "prix": 1000, "quantite": 0},
    {"articles": "Sucre", "prix": 2500, "quantite": 4},
    {"articles": "Huile", "prix": 1500, "quantite": 6},
    {"articles": "Savon", "prix": 1000, "quantite": 0},
    {"articles": "Vinaigre", "prix": 250, "quantite": 3},
  ];
  int total = 0;
  ventes.forEach((vente) {
    if (vente['prix'] > 0) {
      total += (vente['prix'] as int) * (vente['quantite'] as int);
    }
  });

  ventes.forEach(afficher);
  print("Total : $total FCFA");
  
}

void afficher(Map<String, dynamic> vente) {
  if (vente['quantite'] == 0) {
    print("${vente['articles']} : Rupture");
  } 
}
