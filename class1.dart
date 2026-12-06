import 'lib/electromenager.dart';
import 'lib/vaisselle.dart';
import 'produit.dart';

void main() {
  Electromenager four = Electromenager("Four", 25000, 1);
  Electromenager blender = Electromenager("Blender", 30000, 2);
  Vaisselle assiette = Vaisselle("Assiette", 600, "Porcelaine");
  assiette.afficherInformations();
  four.afficherInformations();
  blender.afficherInformations();
  List<Produit> produits = [
    Electromenager("Air fryer", 35000, 1),
    Electromenager("Four", 25000, 2),
    Vaisselle("Assiette", 600, "porcaillene"),
  ];
  for (var produit in produits) {
    produit.afficherInformations();
  }
}
