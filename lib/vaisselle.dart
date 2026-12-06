import '../produit.dart';
class Vaisselle extends Produit {
  String materiau;
  Vaisselle(String nom, int prix, this.materiau) : super(nom, prix);
  @override
  void afficherInformations() {
    super.afficherInformations();
    print("Materiau : $materiau");
  }


}

