import 'package:codereview/domain/usecases/getcodereview_usecase.dart';
import 'package:codereview/domain/usecases/imagecodereview_usecase.dart';
import 'package:codereview/view/Home/bloc/code_event.dart';
import 'package:codereview/view/Home/bloc/code_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CodeBloc extends Bloc<CodeEvent , CodeState>{
  CodeReviewUseCase codeReviewUseCase;
  ImageCodeReviewUseCase imageCodeReviewUseCase;

  CodeBloc(this.codeReviewUseCase , this.imageCodeReviewUseCase) : super(CodeInitial()){

  on<CodeReview>((event, emit) async{
      emit(CodeLoading());
      try{
        final result = await codeReviewUseCase.call(event.code, event.language);
        emit(CodeSuccess(result));
      } catch(e){
        emit(CodeError(e.toString()));
      }
  });

  on<ImageReview>((event, emit) async {
      emit(CodeLoading());
      try{
        await imageCodeReviewUseCase.call(event.image);
        emit(ImageReviewSuccess());
      } catch(e){
        emit(CodeError(e.toString()));
      }
  });
  }
}