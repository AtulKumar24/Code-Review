import 'dart:convert';
import 'dart:io';
import 'package:codereview/core/network/apiclient.dart';
import 'package:codereview/core/network/canceltoken.dart';
import 'package:codereview/core/services/storage/securestorage.dart';
import 'package:codereview/core/services/storage/shared_prefrences.dart';
import 'package:codereview/data/models/userprofile.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:path/path.dart' as path;

class AuthService {
  UserSimplePrefs userSimplePrefs = UserSimplePrefs();
  SecureStorage secureStorage = SecureStorage();
  static const baseUrl = "http://15.134.220.19";
  final CancelToken cancelToken = CancelToken();

  Future<void> signUp({
    required String name,
    required String email,
    required String pass,
    File? photo,
  }) async {
    final uri = Uri.parse("$baseUrl/auth/register");
    final request = http.MultipartRequest("POST", uri);

    request.fields["username"] = name;
    request.fields["email"] = email.toLowerCase().trim();
    request.fields["password"] = pass;



    if (photo != null) {

      final multipartFile = await http.MultipartFile.fromPath(
        "photo",
        photo.path,
        filename: path.basename(photo.path),
        contentType: http.MediaType('image', 'jpeg'),
      );
      request.files.add(multipartFile);
      debugPrint("FILENAME: ${multipartFile.filename}");
      debugPrint("CONTENT TYPE: ${multipartFile.contentType}");
      print("Files to upload: ${request.files.length}");
      if (request.files.isNotEmpty) {
        print("File key: ${request.files.first.field}");
        print("File path: ${photo.path}");
      }
    }

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    if (response.statusCode != 201) {

      debugPrint("Signup error response: $responseBody");

      try {
        final json = jsonDecode(responseBody);
        throw Exception(json["detail"] ?? "Signup failed");
      } catch (_) {
        throw Exception(responseBody);
      }
    }
  }
  Future<UserProfile> getProfile() async {
    final token = await secureStorage.getAccessToken();
    if (token == null) {
      throw Exception("Not authenticated");
    }
    final response = await ApiClient()
        .get("/auth/profile", cancelToken);

    handleAuthError(response);
    if (response.statusCode == 200) {
      return UserProfile.fromJson(jsonDecode(response.body));
    } else {
      throw Exception(jsonDecode(response.body)['detail']);
    }
  }

  Future<UserProfile> logIn({
    required String email,
    required String password,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );
    debugPrint("LOGIN RESPONSE BODY: ${response.body}");

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      await secureStorage.clearAll();
      final accessToken = data['access_token'];
      final refreshToken = data['refresh_token'];

      if (accessToken == null || refreshToken == null) {
        throw Exception("Token missing in login response");
      }

      await secureStorage.saveAccessToken(accessToken);
      await secureStorage.saveRefreshToken(refreshToken);

      return await getProfile();
    } else {
      throw Exception(data['detail'] ?? "Login failed");
    }
  }

  Future<bool> isLoggedIn() async {
    final token = await secureStorage.getAccessToken();
    if (token == null) {
      return false;
    } else {
      return true;
    }
  }

  Future<void> logout() async {
    final token = await secureStorage.getAccessToken();

    if (token != null) {
      try {
        await ApiClient().post("/auth/logout", {}, cancelToken);
      } catch (e) {
        throw Exception(e.toString());
    } finally {
    await secureStorage.clearAll();
    }
  }
  }

  Future<void> handleAuthError(http.Response response) async {
    if (response.statusCode == 401) {
      await secureStorage.deleteAccessToken();
      throw Exception("Session expired");
    }
  }

  Future<UserProfile> updateData({
    required UserProfile user,
    String? name,
    String? photo,
  }) async {
    try {
      final response = await ApiClient().put("/users/changedata", {
        "username": name ?? user.username,
        "photo": photo ?? user.photo,
      }, cancelToken);
      final data = jsonDecode(response.body);
      return UserProfile.fromJson(data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> forgotPassword(String email) async {
    final response = await http.put(
      Uri.parse("$baseUrl/users/forgot-password"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email}),
    );

    if (response.statusCode != 200) {
      debugPrint(response.body);
      throw Exception("Failed to send reset email reason: ${response.body}");
    }
  }

  Future<void> resetPassword({
    required String email,
    required String password,
    required String otp,
  }) async {
    final response = await ApiClient().put("/users/reset-password", {
      "email": email,
      "new_password": password,
      "otp": otp,
    }, cancelToken,
      requiresAuth: false,
    );

    if (response.statusCode != 200) {
      throw Exception(
        jsonDecode(response.body)['detail'] ?? "Password reset failed",
      );
    }
  }
  Future<void> updatePhoto(File newPhoto)async{
    final token = await secureStorage.getAccessToken();
    final uri = Uri.parse("$baseUrl/users/update-photo");
    debugPrint("API CALLED");
    final request = http.MultipartRequest("PUT" , uri);

    request.headers["Authorization"] = "Bearer $token";

    String ext = path.extension(newPhoto.path).replaceAll('.', '').toLowerCase();
    String mimeSubtype = (ext == 'jpg') ? 'jpeg' : ext;

    request.files.add(
      await http.MultipartFile.fromPath(
        "photo",
        newPhoto.path,
        filename: path.basename(newPhoto.path),
        contentType: MediaType('image', mimeSubtype),
      ),
    );

    debugPrint("Image Sent with token: $token");

    final response = await request.send();
    final responseBody = await response.stream.bytesToString();

    debugPrint("response : $responseBody");


    if(response.statusCode != 200){
      debugPrint("Update photo error response: $responseBody");
      throw Exception(responseBody);
    }

  }
  Future<void> deletePhoto()async{
    final token = secureStorage.getAccessToken();

    final uri = Uri.parse("$baseUrl/users/delete-photo");

    final response = await http.delete(
      uri,
      headers: {"Authorization": "Bearer $token"},
    );

    if(response.statusCode != 200){
      throw Exception("Failed to delete photo");
    }
  }
}
