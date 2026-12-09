import 'lib/electromenager.dart';
import 'lib/vaisselle.dart';
import 'produit.dart';

enum StatutCommande { enAttente, validee, expediee, livree, annulee }

class Commande {
  int numero;
  StatutCommande statut;
  Commande(this.numero, this.statut);
  void afficherStatut() {
    switch (statut) {
      case StatutCommande.enAttente:
        print("Votre commande est en attente.");
        break;
      case StatutCommande.validee:
        print("Votre commande est validée.");
        break;
      case StatutCommande.expediee:
        print("Votre commande est expédiée.");
        break;
      case StatutCommande.livree:
        print("Votre commande est livrée.");
        break;
      case StatutCommande.annulee:
        print("Votre commande est annulée.");
        break;
    }
  }

  void afficherCommande() {
    print("Numero $numero de Commande ${statut.name} ");
  }
}

void main() {
  Commande cmd_1 = Commande(1001, StatutCommande.enAttente);
  Commande cmd_2 = Commande(1002, StatutCommande.livree);
  cmd_2.afficherStatut();
  cmd_1.afficherStatut();
  cmd_1.statut = StatutCommande.validee;
  cmd_1.afficherCommande();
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
