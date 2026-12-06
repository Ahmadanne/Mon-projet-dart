void main(){
  for (int i = 1; i <= 10; i++) {
    print(i);
  }
  for (int i = 1; i <= 10; i++) {
    print("5 x $i = ${5*i}");
  }
  int compteur = 1;
  while(compteur <= 5){
    print(compteur);
    compteur++;
  }
  int nombre = 10;
  do {
    print(nombre);
    nombre++;
  } while (nombre < 10);
}
