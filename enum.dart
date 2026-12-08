enum StatutCommande { enAttente, validee, expediee, livree, annulee }

void main() {
  StatutCommande commande = StatutCommande.enAttente;
  print(commande);
  commande = StatutCommande.validee;
  print(commande);
}
