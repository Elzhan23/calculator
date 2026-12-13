import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('mock HTTP client returns a successful response', () async {
    final client = MockClient((request) async {
      expect(request.method, 'GET');
      return http.Response('ok', 200);
    });

    final response = await client.get(Uri.parse('https://example.com'));
    expect(response.statusCode, 200);
    expect(response.body, 'ok');
    client.close();
  });
}
