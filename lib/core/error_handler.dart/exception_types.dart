class ApiException implements Exception {
  const ApiException({required this.exception, required this.statusCode});

  final int statusCode;
  final Object exception;
}

class RequestCancelledException extends ApiException {
  RequestCancelledException({
    required super.exception,
    required super.statusCode,
  });
}

class NoInternetException extends ApiException {
  NoInternetException({
    required super.exception,
    required super.statusCode,
  });
}

class SessionExpired extends ApiException {
  const SessionExpired({
    required super.statusCode,
    required super.exception,
  });
}

class LocalStorageException implements Exception {
  const LocalStorageException({required this.exception, this.errorMessage});

  final String? errorMessage;
  final Object exception;
}

class AccountDisabledException implements Exception {}

class AppException implements Exception {
  const AppException({required this.exception, this.errorMessage});

  final String? errorMessage;
  final Object exception;
}
