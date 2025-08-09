import 'firebase_util.dart';

class TokenHandler {
  static Future<String?> getToken() async {
    final token = await FirebaseUtil.getIdToken();
    return token;
  }
}
