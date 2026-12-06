void main(){
  int plate = 6000;
  int quantite = 3;
  int total = plate + quantite;
  int reduction = 2000;
  int montantFinal = total - reduction;
  print("Plate : $plate\nTotal : $total\nRdutction : $reduction\nMontant Final : $montantFinal");
  double division = 17 /5;
  double modulo = 17 %5;
  print("Divion : $division\nReste de divion : $modulo");

  int age = 24;
  int ageMinimum = 18;
  print(age >= ageMinimum);

  bool aPaye = true;
  bool stockDisponible = true;
  print(aPaye && stockDisponible);
  //print(aPaye || stockDisponible);
}