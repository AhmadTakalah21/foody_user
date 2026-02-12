part of 'auth_service.dart';

@Injectable(as: AuthService)
class AuthServiceImp implements AuthService {
  final dio = DioClient();

  @override
  Future<SignInModel> signIn(SignInPostModel signInPostModel) async {
    try {
      final response = await dio.post(
        "/login",
        data: signInPostModel.toJson(),
      );

      final data = _extractDataSafely(response.data);
      final model = SignInModel.fromJson(data);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", model.token);

      return model;
    } catch (e) {
      throw Exception("SignIn failed: $e");
    }
  }

  @override
  Future<SignInModel> signUp(SignUpPostModel signUpPostModel) async {
    try {
      final response = await dio.post(
        "/register",
        data: signUpPostModel.toJson(),
      );

      final data = _extractDataSafely(response.data);
      final model = SignInModel.fromJson(data);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", model.token);

      return model;
    } catch (e, stacktrace) {
      print("SignUp error: $e\n$stacktrace");
      throw Exception("SignUp failed: $e");
    }
  }

  @override
  Future<void> verify(VerifyModel verifyModel) async {
    try {
      await dio.post(
        "", // TODO: Add correct verify endpoint
        data: verifyModel.toJson(),
      );
    } catch (e) {
      throw Exception("Verification failed: $e");
    }
  }

  @override
  Future<void> signOut() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      print("SignOut using token: $token");

      final response = await dio.post(
        "/logout",
        options: Options(responseType: ResponseType.plain),
      );

      print("Logout response: ${response.data}");

      await prefs.remove("token");
    } catch (e) {
      print("SignOut error: $e");
      throw Exception("SignOut failed: $e");
    }
  }

  Map<String, dynamic> _extractDataSafely(dynamic raw) {
    late final Map<String, dynamic> jsonMap;

    if (raw is String) {
      try {
        jsonMap = json.decode(raw);
      } catch (e) {
        throw Exception("❌ Failed to parse JSON string: $e");
      }
    } else if (raw is Map<String, dynamic>) {
      jsonMap = raw;
    } else {
      throw Exception("❌ Unexpected response format: ${raw.runtimeType}");
    }

    if (!jsonMap.containsKey("data") || jsonMap["data"] == null) {
      throw Exception("❌ Missing 'data' field in response");
    }

    final data = jsonMap["data"];
    if (data is! Map<String, dynamic>) {
      throw Exception("❌ 'data' is not a valid JSON object");
    }

    return data;
  }
}
