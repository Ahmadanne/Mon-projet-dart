import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  //   Mission : créer un fichier produits.json contenant trois produits :
  // Four : prix 85 000, stock 15.
  // Blender : prix 35 000, stock 8.
  // Air fryer : prix 75 000, stock 5.
  // Ton programme doit :
  // Créer une liste de Maps.
  // Convertir cette liste en JSON.
  // Enregistrer les données dans produits.json.
  // Lire le fichier.
  // Reconstruire la liste avec jsonDecode().
  // Afficher le nom et le prix de chaque produit.
  List<Map<String, dynamic>> produits = [
    {"nom": "Four", "prix": 85000, "stock": 15},
    {"nom": "Blender", "prix": 35000, "stock": 8},
    {"nom": "Air fryer", "prix": 75000, "stock": 5},
  ];
  String donnesJson = JsonEncoder.withIndent(" ").convert(produits);
  File fichier = File('produits.json');
  try {
    await fichier.writeAsString(donnesJson);
    String contenu = await fichier.readAsString();
    List<Map<String, dynamic>> produit = (jsonDecode(contenu) as List)
        .map((element) => Map<String, dynamic>.from(element))
        .toList();
    for (var element in produit) {
      print("Produit : ${element["nom"]} Prix ${element["prix"]} stock ${element["stock"]}");
    }
    // print("Four :${produit[0]["nom"]}");
    // print("Blender :${produit[1]}");
    // print("Air fryer :${produit[2]}");
  } catch (e) {
    print("Erreur :  $e");
  }
  // Map<String, dynamic> produits = {
  //   "nom": "Blender",
  //   "prix": 35000,
  //   "stock": 8,
  //   "garantie": 1,
  //   "capacite": 2,
  // };
  // String donnesJson = jsonEncode(produits);
  // File fichier = File('produit.json');
  // await fichier.writeAsString(donnesJson);
  print("Produit enregistré avec succès !");
}
