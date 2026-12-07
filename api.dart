import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  HttpClient client = HttpClient();
  HttpClientRequest request = await client.getUrl(
    Uri.parse('https://jsonplaceholder.typicode.com/posts/'),
  );
  HttpClientResponse response = await request.close();
  if (response.statusCode == 200) {
    String contenu = await response.transform(utf8.decoder).join();
    List<dynamic> publications = jsonDecode(contenu);
    int nombreAffiche = 0;
    for (int i = 0; i < publications.length && i < 5; i++) {
      print("Publication ${i + 1} -Titre : ${publications[i]["title"]}");
      nombreAffiche++;
    }
    print("Nombre total affiché : $nombreAffiche");
    print("Nombre de publication : ${publications.length}");
  } else if (response.statusCode == 404) {
    print("Publication introuvable.");
  } else {
    print("Erreur Serveur : ${response.statusCode}");
  }
  client.close();
}
