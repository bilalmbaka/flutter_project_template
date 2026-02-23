import 'package:wastemonie_mobile_app_v2/core/enums/enums.dart';

class RequestResponse {
  final Status status;
  final dynamic data;

  const RequestResponse({required this.status, required this.data});
}

class BaseState<T> {
  final Status status;
  final String? errorMessage;
  final T? data;
  final Object? exception;

  BaseState({
    required this.status,
    this.errorMessage,
    this.data,
    this.exception,
  });

  factory BaseState.initial({T? data}) {
    return BaseState<T>(status: Status.initial, data: data);
  }

  factory BaseState.loading({T? data}) {
    return BaseState<T>(status: Status.loading, data: data);
  }

  factory BaseState.success(
    T data, {
    bool showDialog = false,
    String message = "",
  }) {
    return BaseState<T>(status: Status.success, data: data);
  }

  factory BaseState.error({
    T? data,
    required String errorMessage,
    Object? exception,
  }) {
    return BaseState<T>(
      status: Status.error,
      errorMessage: errorMessage,
      data: data,
      exception: exception,
    );
  }

  factory BaseState.noNetwork(String errorMessage) {
    return BaseState<T>(status: Status.error, errorMessage: errorMessage);
  }

  bool get isInitial => status == Status.initial;

  bool get isLoading => status == Status.loading;

  bool get isSuccess => status == Status.success;

  bool get isError => status == Status.error || status == Status.failed;

  bool get isNoNetwork => status == Status.noNetwork;
}
