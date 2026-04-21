import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class AuthHelper {

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('jwt');
  }

  static Future<int?> getUserId() async {
    final token = await getToken();

    if (token == null) return null;

    final decoded = JwtDecoder.decode(token);
    print(decoded);

    // hỗ trợ nhiều key backend
    return int.tryParse(decoded['sub'].toString());
  }
}