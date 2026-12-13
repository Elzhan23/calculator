import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_application_1/service/number_api_service.dart';

void main() {
  test('parses a successful number fact response', () async {
    final client = MockClient((request) async {
      expect(request.url.toString(), 'https://numbersapi.com/42?json');
      return http.Response(
        '{"text":"42 is the answer","number":42,"found":true,"type":"trivia"}',
        200,
      );
    });

    final result = await NumberApiService(client: client).getNumberFact(42);
    expect(result.number, 42);
    expect(result.text, '42 is the answer');
    expect(result.found, isTrue);
    expect(result.type, 'trivia');
    client.close();
  });

  test('throws when the server returns an error', () async {
    final client = MockClient((_) async => http.Response('error', 500));
    expect(
      () => NumberApiService(client: client).getNumberFact(10),
      throwsException,
    );
    client.close();
  });
}
