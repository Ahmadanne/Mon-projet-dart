import '../produit.dart';
class Electromenager extends Produit {
  int garantie;
  Electromenager(String nom, int prix, this.garantie) : super(nom, prix);
  @override
  void afficherInformations() {
    super.afficherInformations();
    print("Garantie : ${garantie} ans");
  }
}