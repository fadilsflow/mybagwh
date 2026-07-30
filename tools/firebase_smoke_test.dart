import 'dart:convert';
import 'dart:io';

Future<void> main() async {
  final configFile = File('android/app/google-services.json');
  if (!configFile.existsSync()) {
    stderr.writeln('google-services.json tidak ditemukan.');
    exitCode = 1;
    return;
  }

  final config =
      jsonDecode(await configFile.readAsString()) as Map<String, dynamic>;
  final clients = config['client'] as List<dynamic>;
  final client = clients.cast<Map<String, dynamic>>().firstWhere(
    (entry) =>
        (entry['client_info']
            as Map<String, dynamic>)['android_client_info']['package_name'] ==
        'com.fadilsflow.mybagwh',
  );
  final apiKeys = client['api_key'] as List<dynamic>;
  final apiKey =
      (apiKeys.first as Map<String, dynamic>)['current_key'] as String;

  final uri = Uri.https(
    'firestore.googleapis.com',
    '/v1/projects/liquid-virtue-406311/databases/(default)/documents/products',
    {'pageSize': '20', 'key': apiKey},
  );

  final httpClient = HttpClient();
  try {
    final request = await httpClient.getUrl(uri);
    final response = await request.close();
    final body = await utf8.decodeStream(response);
    final payload = body.isEmpty
        ? <String, dynamic>{}
        : jsonDecode(body) as Map<String, dynamic>;
    final productCount = (payload['documents'] as List<dynamic>?)?.length ?? 0;

    stdout.writeln(
      'Firestore products HTTP ${response.statusCode}; $productCount products',
    );
    if (response.statusCode != HttpStatus.ok) {
      exitCode = 1;
    } else if (productCount < 8) {
      stderr.writeln('Katalog Firestore belum lengkap.');
      exitCode = 1;
    }
  } finally {
    httpClient.close();
  }
}
