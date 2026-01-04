import 'dart:io';
import 'package:codereview/domain/entities/code_review_result_entity.dart';

abstract class CodeReviewRepository{
  Future<CodeReviewEntity> getCodeReviewResult(String code , String language);
  Future<CodeReviewEntity> getImageCodeReviewRequest(File image);
}