import 'dart:io';

import 'package:codereview/domain/entities/code_review_result_entity.dart';
import 'package:equatable/equatable.dart';

abstract class CodeEvent extends Equatable{
  const CodeEvent();

  @override
  List<Object?> get props => [];
}

class CodeReview extends CodeEvent{
  final String code;
  final String language;

  const CodeReview(this.code, this.language);

}

class ImageReview extends CodeEvent{
  final File image;

  const ImageReview(this.image);
}


class CodeAnalyze extends CodeEvent{
  final CodeReviewEntity result;

  const CodeAnalyze(this.result);
}