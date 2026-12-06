class Produit {
  String nom;
  int prix;
  //int _stock;
  Produit(this.nom, this.prix);
  // Produit.sansStock(this.nom, this.prix) : _stock = 0;
  // int get stock {
  //   return _stock;
  // }

  // set stock(int nouvelleValeur) {
  //   if (nouvelleValeur >= 0) {
  //     _stock = nouvelleValeur;
  //   } else {
  //     print("Erreur : le stock ne peut pas être négatif !");
  //   }
  // }

  void afficherInformations() {
    print("Nom : $nom");
    print("Prix : $prix");
    //print("Stock : $stock");
  }
}


