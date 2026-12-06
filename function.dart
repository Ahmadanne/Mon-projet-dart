void afficherBienvenue(){
  print("Bienvenue chez Laoubia Boutique !");
}

void presenterClient(String nom, int age){
  print("Nom client $nom Âge $age ans");
 
}
int addition(int a,int b){
  return a + b;
}
int calculerTotal(int prix ,int quantite){
  return prix * quantite ;
}
int calculerMontantFinal(int total, int reduction){
   return total - reduction;
}
void main(){
    afficherBienvenue();
    afficherBienvenue();
    afficherBienvenue();
    presenterClient("Amadou", 24);
    print(addition(15000, 5000));
    int total = calculerTotal(2500, 4);
    int montantFinal = calculerMontantFinal(total, 2000);
    print("Montant final : $montantFinal");
}