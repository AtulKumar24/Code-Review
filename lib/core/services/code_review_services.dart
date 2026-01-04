import 'dart:convert';
import 'dart:io';
import 'package:codereview/core/network/apiclient.dart';
import 'package:codereview/core/network/canceltoken.dart';
import 'package:codereview/core/services/storage/securestorage.dart';
import 'package:codereview/data/models/code_review_result_model.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as path;


class CodeReviewServices{
  final ApiClient apiClient;
  final CancelToken cancelToken = CancelToken();
  static const baseUrl = "http://15.134.220.19";


  CodeReviewServices(this.apiClient);

  Future<CodeReviewModel> getCodeReviewResult({required String code, required String language}) async{
    final url = "/code-review/";

    final response = await ApiClient().post(url,
        {
      "code": code,
      "language": language,
      }
    , cancelToken);

    if(response.statusCode == 429){
      throw Exception("Daily limit reached. Try again tomorrow!");
    }
    if(response.statusCode != 200){
      throw Exception("Failed to get code review result");
    }
    final Map<String, dynamic> json =
    jsonDecode(response.body) as Map<String, dynamic>;

    return CodeReviewModel.fromJson(json);
  }

  Future<CodeReviewModel> getImageCodeReviewRequest(File image)async{
    final url = "$baseUrl/image-code-review";
    final token = await SecureStorage().getAccessToken();

    if(token == null){
      throw Exception("Not authenticated");
    }

    final request = http.MultipartRequest("POST", Uri.parse(url));

    request.headers["Authorization"] = "Bearer $token";

    request.files.add(
      await http.MultipartFile.fromPath(
        "image",
        image.path,
        filename: path.basename(image.path),
      )
    );
    final streamedResponse = await request.send();

    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return CodeReviewModel.fromJson(data);
    } else {
      throw Exception("Failed to get code review: ${response.statusCode}");
    }
  }
}