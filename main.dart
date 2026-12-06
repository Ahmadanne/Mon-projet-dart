void main() {
  try {
    List<Map<String, dynamic>> user = [
      {"nom": "Amadou", "age": 24, "statut": true},
      {"nom": "Bineta", "age": 28, "statut": true},
      {"nom": "Soumare", "age": 26, "statut": false},
      {"nom": "Mamadou", "age": 44, "statut": true},
      {"nom": "Alssane", "age": 22, "statut": false},
      {"nom": "Seydou", "age": 23, "statut": true},
    ];
    for (int i = 0; i < user.length; i++) {
      if (user[i]['statut'] == true) {
        print(
          "Salut j'ai m'appele ${user[i]['nom']} et j'ai ${user[i]['age']} ans",
        );
      } else {
        print("${user[i]['nom']} hors ligne ");
      }
    }
  } catch (e) {
    print("erreur $e");
  }
  try {
    final n = int.parse("abc");
    print(n);
  } catch (e) {
    print("erreur $e");
  }
  print(division(10, 2));
  int a = 12;
  int b = 10;
  print(a +b);
}

double division(double a, double b) {
  if (b == 0) {
    print("impossible de diviser par zero ");
    return 0;
  }
  return a / b;

}
