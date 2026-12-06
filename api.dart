import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  HttpClient client = HttpClient();
  HttpClientRequest request = await client.getUrl(
    Uri.parse('https://jsonplaceholder.typicode.com/posts/1'),
  );
  HttpClientResponse response = await request.close();
  String contenu = await response.transform(utf8.decoder).join();
  print(contenu);
  print(response.statusCode);
  client.close();
}
