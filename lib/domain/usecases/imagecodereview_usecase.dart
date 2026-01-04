import 'dart:io';
import 'package:codereview/data/repositories/code_review_repository.dart';
import 'package:codereview/domain/entities/code_review_result_entity.dart';

class ImageCodeReviewUseCase{
  final CodeReviewRepository authRepository;

  ImageCodeReviewUseCase(this.authRepository);

  Future<CodeReviewEntity> call(File image){
    return authRepository.getImageCodeReviewRequest(image);
  }
}