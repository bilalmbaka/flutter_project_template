class ResponseDTO {
  final bool success;
  final String message;
  int? statusCode;
  dynamic data;

  ResponseDTO({
    required this.success,
    required this.message,
    required this.data,
    this.statusCode,
  });

  factory ResponseDTO.fromJson(Map<String, dynamic> json) {
    return ResponseDTO(
      success: json['success'] ?? true,
      message: json['message'] ?? '',
      statusCode: json['statusCode'],
      data: json as dynamic,
    );
  }

  @override
  String toString() {
    return 'Response{success: $success, message: $message, data: $data, statusCode: $statusCode}';
  }
}

class ApiResponse<T> {
  final int statusCode;
  final T data;

  const ApiResponse({required this.statusCode, required this.data});
}
