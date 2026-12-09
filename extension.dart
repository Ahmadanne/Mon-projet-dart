extension PrixExtension on int {
  String convertirPrix() {
    return "$this FCFA";
  }
}

void main() {
  int prixFour = 95000;
  int prixBlender = 35000;
  String prixFourF = prixFour.convertirPrix();
  String prixBlenderF = prixBlender.convertirPrix();
  print(prixFourF);
  print(prixBlenderF);
}
