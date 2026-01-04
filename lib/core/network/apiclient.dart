import 'dart:async';
import 'dart:convert';

import 'package:codereview/core/network/canceltoken.dart';
import 'package:codereview/core/services/storage/securestorage.dart';
import 'package:http/http.dart' as http;

class ApiClient{
 static const baseUrl = "http://15.134.220.19";
 final SecureStorage secureStorage = SecureStorage();

 bool _isRefreshing = false;
 Future<void>? _refreshFuture;

 Future<void> refreshAccessToken() async {
   final refreshToken = await secureStorage.getRefreshToken();
   if (refreshToken == null) {
     await secureStorage.clearAll();
     throw Exception("Session expired");
   }

   final response = await http.post(
     Uri.parse("$baseUrl/auth/refresh"),
     headers: {"Content-Type": "application/json"},
     body: jsonEncode({"refresh_token": refreshToken}),
   );

   if (response.statusCode == 200) {
     final data = jsonDecode(response.body);

     final newAccessToken = data["access_token"];
     final newRefreshToken = data["refresh_token"];
     if (newAccessToken == null) {
       throw Exception("Invalid refresh response");
     }
     await secureStorage.saveAccessToken(newAccessToken);

   if (newRefreshToken != null) {
     await secureStorage.saveRefreshToken(newRefreshToken);
   }
   else {
     await secureStorage.clearAll();
     throw Exception("Session expired");
   }
 }
}

 Future<void> safeRefreshAccessToken() {
   if (_isRefreshing && _refreshFuture != null) {
     // someone else is already refreshing → wait
     return _refreshFuture!;
   }

   _isRefreshing = true;

   _refreshFuture = refreshAccessToken().whenComplete(() {
     _isRefreshing = false;
     _refreshFuture = null;
   });

   return _refreshFuture!;
 }

 Future<Map<String , String>> authHeader()async{
   final token = await secureStorage.getAccessToken();
   if(token == null){
     throw Exception("Not authenticated");
   }
   return {
     'Authorization': 'Bearer $token',
     'Content-Type': 'application/json'
   };
 }

 void _logRequest(String method, String url, http.Response response) {
   print("🔵 $method $url");
   print("🟡 Status: ${response.statusCode}");
   print("🟢 Body: ${response.body}");
 }

 Future<http.Response> retryWithBackoff(
     Future<http.Response> Function() request,
     CancelToken? cancelToken,
     {int maxRetries = 3}
     )async{
    int attempt = 0;

    while(true){
      if (cancelToken?.isCancel == true) {
        throw Exception("Request canceled");
      }
      try{
        return await request();
      }on TimeoutException{
        if(attempt >= maxRetries){
          throw Exception("Network Timeout");
        }
        final delay = Duration(seconds: 1 << attempt);
        await Future.delayed(delay);
        attempt++;
      }
    }
 }

 Future<http.Response> request(
     String url,
     String method,
     Future<http.Response> Function(Map<String,String>) call,
     CancelToken? cancelToken,
     {bool requiresAuth = true}
     )async{
   try {
     if (cancelToken?.isCancel == true){
       throw Exception("Request canceled");
     }
     final headers = requiresAuth ? await authHeader() : {
       'Content-Type': 'application/json'
     };
     final response = await retryWithBackoff(() {
       if (cancelToken?.isCancel == true){
         throw Exception("Request canceled");
       }
       return call(headers)
           .timeout(const Duration(seconds: 20));
     } , cancelToken);


   _logRequest(method , url , response);

     if (cancelToken?.isCancel == true){
       throw Exception("Request canceled");
     }

   if(response.statusCode == 401){
     if (url == "/auth/refresh") {
       await secureStorage.clearAll();
       throw Exception("Session expired");
     }
     await safeRefreshAccessToken();
     if (cancelToken?.isCancel == true){
       throw Exception("Request canceled");
     }
    final newHeader = await authHeader();
    final retryResponse = await retryWithBackoff(() {
      if (cancelToken?.isCancel == true){
        throw Exception("Request canceled");
      }
      return call(newHeader)
          .timeout(const Duration(seconds: 20));
    } , cancelToken);
    _logRequest(method , url , retryResponse);
     if (cancelToken?.isCancel == true){
       throw Exception("Request canceled");
     }
    return retryResponse;
   }
   return response;
   } on TimeoutException{
     throw Exception("Network Timeout");
   } catch(e){
     throw Exception(e.toString());
   }
 }

 Future<http.Response> get(String url , CancelToken? cancelToken , {bool requiresAuth = true})async{
   return request(url , 'GET' , (headers) => http.get(Uri.parse("$baseUrl$url"), headers: headers) , cancelToken , requiresAuth: requiresAuth);
 }
 Future<http.Response> put(String url , Map<String , dynamic> body,CancelToken? cancelToken , {bool requiresAuth = true}) async{
   return request(url , 'PUT' , (headers) => http.put(Uri.parse("$baseUrl$url"), headers: headers, body: jsonEncode(body)) , cancelToken , requiresAuth: requiresAuth);
 }
 Future<http.Response> post(String url , Map<String , dynamic> body,CancelToken? cancelToken , {bool requiresAuth = true}) async{
   return request(url , 'POST' , (headers) => http.post(Uri.parse("$baseUrl$url"), headers: headers, body: jsonEncode(body)) , cancelToken, requiresAuth: requiresAuth);
 }
 Future<http.Response> delete(String url,CancelToken? cancelToken , {bool requiresAuth = true}) async{
   return request(url , 'DELETE' , (headers) => http.delete(Uri.parse("$baseUrl$url") , headers: headers) , cancelToken , requiresAuth: requiresAuth);
 }
}
