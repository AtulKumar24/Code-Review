import 'package:codereview/data/repositories/code_review_repository.dart';
import 'package:codereview/domain/entities/code_review_result_entity.dart';

class CodeReviewUseCase{
  final CodeReviewRepository codeReviewRepository;

  CodeReviewUseCase(this.codeReviewRepository);

  Future<CodeReviewEntity> call(String code , String language){
    return codeReviewRepository.getCodeReviewResult(
      code,
      language,
    );
  }
}