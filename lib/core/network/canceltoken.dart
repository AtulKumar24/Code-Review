
class CancelToken{
  bool isCancel = false;

  bool get isCancelled => isCancel;

  void cancel(){
    isCancel = true;
  }
}