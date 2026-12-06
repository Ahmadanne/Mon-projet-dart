void main(){
  int age = 17;
  if (age >= 18) {
    print("Tu est majeur");
  }else{
    print("Tu est mineur");
  }
  int note = 16;
  if (note >= 17) {
    print("Excellent");
  } else if(note >= 14){
    print("Très bien");
  } else if(note >= 10){
    print("Passable");
  }else {
    print("Insuffisant");
  }
  int stock = 0;
  if (stock > 0) {
    print("Produit disponible");
  }else{
    print("Produit indisponible ");
  }
  int montantAchat = 60000;
  if (montantAchat > 50000) {
    print("Réduction accordé");
  }else{
    print("Aucune réduction.");
  }
}