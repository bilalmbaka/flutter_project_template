import 'package:wastemonie_mobile_app_v2/core/error_handler.dart/exception_types.dart';

class LocalStorageErrorHandler {
  static LocalStorageException handleException(Object exception, StackTrace s) {
    return LocalStorageException(exception: exception);
  }
}
