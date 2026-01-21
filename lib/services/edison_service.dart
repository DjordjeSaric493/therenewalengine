import 'package:the_renewal_engine_client/the_renewal_engine_client.dart';

class EdisonService {
  // Client sada dolazi iz the_renewal_engine_client paketa
  final Client client;

  EdisonService({required this.client});

  Future<String> getButlerAdvice(UserStats stats) async {
    try {
      // client.butler se generiše automatski ako si u serveru 
      // napravio ButlerEndpoint i pokrenuo 'serverpod generate'
      final response = await client.butler.getButlerAdvice(stats);
      return response;
    } catch (e) {
      print('Edison Service Error: $e');
      return "My apologies, Sir, but I'm having trouble connecting to the manor.";
    }
  }
}