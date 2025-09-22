import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
// import '../models/verse_of_day.dart';
import '../models/programme_model.dart';

class ProgrammeService {
  // Liste des URLs à tester dans l'ordre
  static const List<String> apiUrls = [
    'http://10.0.2.2:8000/api/',        // Émulateur Android
    'http://127.0.0.1:8000/api/',       // Localhost
    'http://10.68.7.64:8000/api/',  
    'http://10.192.228.64:8000/api/',
    'http://192.168.74.64:8000/api/', // Adresse réseau
  ];

  static const String cacheKey = 'programme_of_day';
  static const String cacheDateKey = 'programme_of_day_date';

  // Vider le cache pour forcer un rafraîchissement
  static Future<void> clearCache() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(cacheKey);
    await prefs.remove(cacheDateKey);
  }

  // Récupérer le programme en forçant le rafraîchissement (sans cache)
  static Future<ProgrammeOfDay> fetchProgrammeOfDayForced() async {
    await clearCache();
    return fetchProgrammeOfDay();
  }

  // Récupérer le verset, soit depuis le cache, soit depuis l’API

  static Future<ProgrammeOfDay> fetchProgrammeOfDay() async {
    final prefs = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(
      0,
      10,
    ); // YYYY-MM-DD

    // Vérifier si on a un cache valide
    final cachedDate = prefs.getString(cacheDateKey);
    final cachedProgramme = prefs.getString(cacheKey);

    if (cachedProgramme != null && cachedDate == today) {
      // Retourner le programme depuis le cache
      final data = jsonDecode(cachedProgramme);
      print('Programme depuis cache: $data');
      print('Type de data: ${data.runtimeType}');
      return ProgrammeOfDay.fromJson(data);
    }

    // Sinon, récupérer depuis l'API en testant chaque URL
    Exception? lastException;
    
    for (String apiUrl in apiUrls) {
      final url = '${apiUrl}event/next';
      print('Tentative de connexion à: $url');

      try {
        final response = await http
            .get(Uri.parse(url), headers: {'Accept': 'application/json'})
            .timeout(Duration(seconds: 5)); // Timeout réduit à 5 secondes

         print('Status code programme: ${response.statusCode}');
         print('Response body programme: ${response.body}');

        if (response.statusCode == 200) {
          final responseBody = json.decode(response.body);
          
          print('Programme du jour récupéré: ${responseBody}');
          // Sauvegarder dans le cache
          await prefs.setString(cacheKey, jsonEncode(responseBody));
          await prefs.setString(cacheDateKey, today);

          return ProgrammeOfDay.fromJson(responseBody);
        } else if(response.statusCode == 404) {
          // Extraire le message de l'API
          final responseBody = json.decode(response.body);
          final message = responseBody['message'] ?? 'Aucun programme trouvé';
          print('Lancement exception NO_PROGRAMME_FOUND: $message');
          // Ne pas continuer avec les autres URLs, retourner immédiatement l'erreur
          throw Exception('NO_PROGRAMME_FOUND:$message');
        } else {
          lastException = Exception(
            'Erreur HTTP ${response.statusCode}: ${response.body}',
          );
        }
      } catch (e) {
        // Si c'est une exception NO_PROGRAMME_FOUND, la relancer immédiatement
        if (e.toString().contains('NO_PROGRAMME_FOUND:')) {
          throw e;
        }
        // print('Erreur de connexion pour $url: $e');
        lastException = Exception('Connexion échouée pour $url: $e');
        continue; // Essayer l'URL suivante
      }
    }
    
    // Si aucune URL n'a fonctionné
    throw lastException ?? Exception('Impossible de se connecter au serveur');
  }
}
