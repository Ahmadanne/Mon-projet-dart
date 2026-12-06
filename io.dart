import 'dart:io';

Future<void> main() async {
  // Écris un programme qui :
  // Désigne un fichier stock.txt.
  // Vérifie s'il existe.
  // S'il n'existe pas, le crée.
  // S'il existe déjà, affiche un message.
  // Demande ensuite à Dart de lire son contenu.
  // Utilise try/catch pour gérer
  File fichier = File("stock.txt");

  bool existe = await fichier.exists();
  if (!existe) {
    await fichier.create();
    print("Fichier créé avec succès !");
  } else {
    print("Ce fichier existe déjà !");
  }
  await fichier.writeAsString(
    'Four :15\nBlender :8 \nAir fryer :5'
  );
  print("Produits enregistrés avec succès !");
  try {
    String contenu = await fichier.readAsString();
    print(contenu);
  } catch (e) {
    print("Erreur : impossible de lire le fichier.");
  }
}
