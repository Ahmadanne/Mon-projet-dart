//function generics.


void afficherInformation<T>(T information) {
  print(information);
}

// Les class generics.
class Stock<A, B> {
  A nom;
  B valeur;
  Stock(this.nom, this.valeur);
  void afficherProduit() {
    print("Prix $valeur du $nom");
    
  }
}

class BoiteNombre<T extends num> {
  T valeur;
  BoiteNombre(this.valeur);
  void afficherValeur() {
    print(valeur);
  }
}

void main() {
  BoiteNombre<int> prix2 = BoiteNombre(250000);
  BoiteNombre<double> poids = BoiteNombre(15.5);
  prix2.afficherValeur();
  poids.afficherValeur();
  Stock<String,int> four = Stock<String,int>("Four",95000);
  Stock<String,double> poids2 = Stock<String,double>("Four",15.5);
  four.afficherProduit();
  poids2.afficherProduit();
  afficherInformation<String>("Binamou group");
  afficherInformation<int>(250000);
  afficherInformation<double>(15.5);
  afficherInformation<bool>(true);
}
