# README — Mon parcours d'apprentissage Dart

## Projet pédagogique : BINAMOU GROUP

* **Langage :** Dart
* **Environnement de travail :** Termux sur Android
* **Niveau :** Débutant — Progression vers le développement mobile

---

## 1. Présentation

Ce dépôt documente mon apprentissage du langage **Dart** et les bases de la programmation orientée vers le développement mobile.

Mon objectif est de maîtriser progressivement Dart, comprendre la logique de programmation et être capable de développer des applications mobiles fonctionnelles.

J'utilise des exemples inspirés de mon projet commercial **BINAMOU GROUP** pour mettre en pratique les notions apprises.

---

## 2. Les bases de Dart

### 2.1. Structure d'un programme

Un programme Dart commence généralement par la fonction `main()`.

```dart
void main() {
  print("Bonjour Dart !");
}
```

* `void` : indique que la fonction ne retourne aucune valeur.
* `main()` : point d'entrée du programme.
* `print()` : affiche un résultat dans la console.

### 2.2. Les variables et les types de données

Les principaux types étudiés :

| Type | Utilisation | Exemple |
| :--- | :--- | :--- |
| `String` | Texte | `"BINAMOU"` |
| `int` | Nombre entier | `50000` |
| `double` | Nombre décimal | `12.5` |
| `bool` | Valeur logique | `true` |
| `dynamic` | Type dynamique | `"Bonjour"` |

Exemple :

```dart
String nom = "Air fryer";
int prix = 65000;
double poids = 8.5;
bool disponible = true;
```

### 2.3. Les conditions

Les conditions permettent de répéter ou d'exécuter différentes instructions selon une situation.

Notions étudiées :

* `if`
* `else if`
* `else`

```dart
int stock = 10;

if (stock > 0) {
  print("Produit disponible");
} else {
  print("Produit indisponible");
}
```

### 2.4. Les boucles

Les boucles permettent de répéter des instructions.

Notions étudiées :

* `for`
* `while`
* `do while`

Exemple :

```dart
for (int i = 0; i < 5; i++) {
  print("Produit ${i + 1}");
}
```

### 2.5. Les opérateurs

Quelques opérateurs étudiés :

| Opérateur | Signification |
| :---: | :--- |
| `+` | Addition |
| `-` | Soustraction |
| `*` | Multiplication |
| `/` | Division |
| `~/` | Division entière |
| `%` | Modulo |
| `==` | Égalité |
| `!=` | Différence |
| `>` | Supérieur |
| `<` | Inférieur |
| `&&` | ET logique |
| `\|\|` | OU logique |
| `!` | Négation |

---

## 3. Les fonctions

Une fonction permet de regrouper des instructions afin de les réutiliser.

Exemple :

```dart
int calculerTotal(int prix, int quantite) {
  return prix * quantite;
}

void main() {
  int total = calculerTotal(50000, 3);
  print("Total : $total");
}
```

Notions étudiées :

* Déclaration des fonctions.
* Paramètres.
* Valeurs de retour.
* `return`.
* Fonctions avec et sans retour.

---

## 4. Les collections

### 4.1. `List`

Une liste permet de stocker plusieurs éléments.

```dart
List<String> produits = [
  "Assiette",
  "Verre",
  "Casserole",
  "Four"
];
```

Opérations étudiées :

* `add()`
* `remove()`
* `removeAt()`
* `contains()`
* `sort()`
* `length`

### 4.2. `Set`

Un `Set` stocke des éléments uniques.

```dart
Set<String> categories = {
  "Vaisselle",
  "Électroménager",
  "Décoration"
};
```

> Les doublons sont automatiquement éliminés.

### 4.3. `Map`

Une `Map` stocke des données sous forme de clés et de valeurs.

```dart
Map<String, dynamic> produit = {
  "nom": "Four",
  "prix": 95000,
  "stock": 12
};
```

Notions étudiées :

* `keys`
* `values`
* `entries`
* `containsKey()`
* `containsValue()`
* `remove()`
* `??`

### 4.4. `List>`

Cette structure permet de gérer plusieurs produits avec différentes informations.

```dart
List> produits = [
  {
    "nom": "Four",
    "prix": 95000,
    "stock": 12
  },
  {
    "nom": "Blender",
    "prix": 35000,
    "stock": 15
  }
];
```

---

## 5. La programmation orientée objet (POO)

La POO permet de structurer un programme autour des classes et des objets.

### 5.1. Les classes et les objets

```dart
class Produit {
  String nom;
  int prix;

  Produit(this.nom, this.prix);

  void afficherInformations() {
    print("Nom : $nom");
    print("Prix : $prix");
  }
}
```

Création d'un objet :

```dart
Produit four = Produit("Four", 95000);
```

### 5.2. Les constructeurs

Notions étudiées :

* Constructeur principal.
* Constructeur nommé.
* Initialisation des attributs.

Exemple :

```dart
class Produit {
  String nom;
  int prix;
  int stock;

  Produit(this.nom, this.prix, this.stock);

  Produit.sansStock(this.nom, this.prix)
      : stock = 0;
}
```

### 5.3. L'encapsulation

L'encapsulation permet de protéger les données d'une classe.

```dart
class Produit {
  int _stock;

  Produit(this._stock);

  int get stock => _stock;

  set stock(int valeur) {
    if (valeur >= 0) {
      _stock = valeur;
    }
  }
}
```

Notions étudiées :

* Attribut privé avec `_`.
* Getter.
* Setter.
* Protection des données.

### 5.4. L'héritage

L'héritage permet à une classe de récupérer les propriétés et méthodes d'une autre classe.

```dart
class Electromenager extends Produit {
  int garantie;

  Electromenager(
    String nom,
    int prix,
    int stock,
    this.garantie
  ) : super(nom, prix, stock);
}
```

Notions étudiées :

* `extends`
* `super`
* `@override`
* Polymorphisme.

---

## 6. La gestion des erreurs

La gestion des erreurs permet d'éviter les interruptions imprévues du programme.

### 6.1. `try` et `catch`

```dart
void main() {
  try {
    int resultat = 10 ~/ 0;
    print(resultat);
  } catch (e) {
    print("Erreur : $e");
  }
}
```

### 6.2. `throw`

`throw` permet de déclencher volontairement une erreur.

```dart
int effectuerVente(int stock, int quantite) {
  if (quantite <= 0) {
    throw Exception("Quantité invalide");
  }

  if (quantite > stock) {
    throw Exception("Stock insuffisant");
  }

  return stock - quantite;
}
```

### 6.3. `finally`

`finally` permet d'exécuter des instructions à la fin du traitement, qu'une erreur se produise ou non.

```dart
void main() {
  try {
    int quantite = 0;

    if (quantite <= 0) {
      throw Exception("Quantité invalide");
    }
  } catch (e) {
    print("Erreur : $e");
  } finally {
    print("Calcul terminé.");
  }
}
```

---

## 7. La programmation asynchrone

La programmation asynchrone permet de réaliser certaines opérations sans bloquer inutilement l'exécution du programme.

Notions étudiées :

* `Future`
* `async`
* `await`
* `Future.wait()`

Exemple :

```dart
Future<int> obtenirPrix() async {
  await Future.delayed(Duration(seconds: 2));
  return 85000;
}

Future<void> main() async {
  int prix = await obtenirPrix();
  print("Prix : $prix");
}
```

---

## 8. La gestion des fichiers

Dart permet de lire et d'écrire des fichiers avec la bibliothèque `dart:io`.

Exemple :

```dart
import 'dart:io';

Future<void> main() async {
  File fichier = File("produits.txt");

  await fichier.writeAsString(
    "Four : 15\nBlender : 8"
  );

  String contenu = await fichier.readAsString();

  print(contenu);
}
```

Notions étudiées :

* `File()`
* `writeAsString()`
* `readAsString()`
* `exists()`
* `FileMode.append`
* Gestion asynchrone des fichiers.

---

## 9. Le format JSON

JSON permet d'échanger et de stocker des données structurées.

Bibliothèque utilisée :

```dart
import 'dart:convert';
```

### 9.1. `jsonEncode()`

Transforme un objet Dart en texte JSON.

```dart
String donnees = jsonEncode(produit);
```

### 9.2. `jsonDecode()`

Transforme un texte JSON en objet Dart.

```dart
Map<String, dynamic> resultat = jsonDecode(donnees);
```

### 9.3. Enregistrement JSON dans un fichier

J'ai également appris à :

* Transformer une `Map` en JSON.
* Enregistrer les données dans un fichier.
* Lire le contenu du fichier.
* Décoder les données pour les exploiter.

---

## 10. Les API et les requêtes HTTP

Une API permet à deux applications ou systèmes informatiques de communiquer et d'échanger des données.

### 10.1. Les principales méthodes HTTP

| Méthode | Fonction |
| :--- | :--- |
| `GET` | Récupérer des données |
| `POST` | Envoyer ou créer des données |
| `PUT` | Modifier des données |
| `DELETE` | Supprimer des données |

### 10.2. Utilisation de `HttpClient`

Bibliothèques utilisées :

```dart
import 'dart:convert';
import 'dart:io';
```

Exemple de requête `GET` :

```dart
HttpClient client = HttpClient();

HttpClientRequest request = await client.getUrl(
  Uri.parse("[https://jsonplaceholder.typicode.com/posts/1](https://jsonplaceholder.typicode.com/posts/1)")
);

HttpClientResponse response = await request.close();
```

### 10.3. Les codes HTTP

| Code | Signification |
| :---: | :--- |
| `200` | Requête réussie |
| `201` | Ressource créée |
| `400` | Mauvaise requête |
| `404` | Ressource introuvable |
| `500` | Erreur interne du serveur |

### 10.4. Lire une réponse JSON

```dart
String contenu = await response
    .transform(utf8.decoder)
    .join();

Map<String, dynamic> publication = jsonDecode(contenu);

print(publication["title"]);
print(publication["body"]);
```

> J'ai également appris à vérifier le code HTTP avant de décoder la réponse.

---

## 11. Mini-projet pratique : API de publications

**Objectif :** récupérer les publications d'une API et afficher les cinq premiers titres.

**API utilisée :** `https://jsonplaceholder.typicode.com/posts/`

Compétences mises en pratique :

* Connexion à une API.
* Requête HTTP `GET`.
* Vérification du statut HTTP.
* Lecture du contenu JSON.
* Conversion en `List<dynamic>`.
* Parcours avec une boucle `for`.
* Accès aux éléments d'une `Map`.
* Limitation de l'affichage avec `&&`.
* Utilisation d'un compteur avec `++`.

Extrait de la logique utilisée :

```dart
int nombreAffiche = 0;

for (int i = 0; i < publications.length && i < 5; i++) {
  print(
    "Publication ${i + 1} - Titre : ${publications[i]["title"]}"
  );

  nombreAffiche++;
}

print("Nombre total affiché : $nombreAffiche");
print("Nombre de publications : ${publications.length}");
```

> Ce mini-projet a été exécuté avec succès dans Termux.

---

## 12. Environnement de développement

Mon environnement actuel :

* **Smartphone :** Samsung Galaxy S24 Ultra.
* **Système :** Android.
* **Terminal :** Termux.
* **Langage :** Dart.
* **Exercices :** programmation console et projets pratiques.

---

## 13. Méthode d'apprentissage

Ma méthode de formation repose sur plusieurs principes :

1. Comprendre chaque notion avant de passer à la suivante.
2. Écrire moi-même les exercices.
3. Recevoir une correction détaillée.
4. Refaire les exercices en cas d'erreur.
5. Réaliser des projets pratiques.
6. Utiliser des exemples inspirés de **BINAMOU GROUP**.

---

## 14. Prochaines étapes

Les prochaines compétences à approfondir :

* [ ] Gestion avancée des erreurs.
* [ ] Approfondissement des API REST.
* [ ] Requêtes `POST`, `PUT` et `DELETE`.
* [ ] Organisation d'un projet Dart en plusieurs fichiers.
* [ ] Tests et débogage.
* [ ] Flutter et développement d'applications mobiles.
* [ ] Connexion à une base de données.
* [ ] Développement d'une application commerciale pour **BINAMOU GROUP**.

---

## Conclusion

Ce parcours m'a permis de passer des bases de Dart à la manipulation de données, à la programmation orientée objet, à la gestion des fichiers et à la communication avec des API HTTP.

Mon objectif final est de devenir développeur mobile et de mettre mes compétences au service de projets concrets, notamment les solutions numériques de **BINAMOU GROUP**.

Chaque notion apprise est une étape vers la maîtrise du développement logiciel.
