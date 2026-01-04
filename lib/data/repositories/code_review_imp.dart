import 'dart:io';
import 'package:codereview/core/services/code_review_services.dart';
import 'package:codereview/data/mappers/code_review_mapper.dart';
import 'package:codereview/data/repositories/code_review_repository.dart';
import 'package:codereview/domain/entities/code_review_result_entity.dart';

class CodeReviewRepositoryImp implements CodeReviewRepository{
  final CodeReviewServices codeReviewService;

  CodeReviewRepositoryImp(this.codeReviewService);

  @override
  Future<CodeReviewEntity> getCodeReviewResult(String code, String language) async{
    final model = await codeReviewService.getCodeReviewResult(code: code, language: language);

    return CodeReviewMapper.toEntity(model);
  }

  @override
  Future<CodeReviewEntity> getImageCodeReviewRequest(File image) async{
    final model = await codeReviewService.getImageCodeReviewRequest(image);

    return CodeReviewMapper.toEntity(model);
  }
}