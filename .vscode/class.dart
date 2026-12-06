class Produit {
  String nom;
  int prix;
  int _stock;
  Produit(this.nom, this.prix, this._stock);
  Produit.sansStock(this.nom, this.prix) : _stock = 0;
  get stock {
    return _stock;
  }

  set stock(int nouvelleValeur) {
    if (nouvelleValeur >= 0) {
      _stock = nouvelleValeur;
    }
  }

  void afficherInformations() {
    print("Nom : $nom");
    print("Prix : $prix");
    print("Stock : $stock");
  }
}

void main() {
  Produit four = Produit("Four", 25000, 12);
  four.stock = 35;
  print(four.stock);
  four.stock = -5;
  print(four.stock);
  Produit blender = Produit.sansStock("Blender", 30000);
  four.afficherInformations();
  blender.afficherInformations();
}
