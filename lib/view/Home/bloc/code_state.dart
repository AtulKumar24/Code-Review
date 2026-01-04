import 'package:codereview/domain/entities/code_review_result_entity.dart';
import 'package:equatable/equatable.dart';

abstract class CodeState extends Equatable{
  const CodeState();

  @override
  List<Object?> get props => [];
}

class CodeInitial extends CodeState{}

class CodeLoading extends CodeState{}

class CodeSuccess extends CodeState{
  final CodeReviewEntity result;

  const CodeSuccess(this.result);

  @override
  List<Object?> get props => [result];
}

class ImageReviewSuccess extends CodeState{}

class CodeError extends CodeState{
  final String message;

  const CodeError(this.message);
}

