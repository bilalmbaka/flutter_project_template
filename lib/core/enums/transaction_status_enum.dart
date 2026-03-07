import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/core/style/app_colors.dart';

enum TransactionStatus {
  success,
  pending,
  reversed,
  failed;

  bool get isSuccess => this == TransactionStatus.success;
  bool get isPending => this == TransactionStatus.pending;
  bool get isReversed => this == TransactionStatus.reversed;
  bool get isFailed => this == TransactionStatus.failed;

  factory TransactionStatus.fromJson(String json) {
    switch (json) {
      case "success" || "successful":
        return TransactionStatus.success;
      case "pending":
        return TransactionStatus.pending;
      case "reversed":
        return TransactionStatus.reversed;
      case "failed" || "declined" || "rejected":
        return TransactionStatus.failed;
      default:
        return TransactionStatus.values.firstWhere(
          (e) => e.name == json.toLowerCase(),
          orElse: () => TransactionStatus.pending,
        );
    }
  }

  Color get color {
    switch (this) {
      case TransactionStatus.success:
        return AppColors.primaryColor;
      case TransactionStatus.reversed:
        return AppColors.orange;
      case TransactionStatus.pending:
        return AppColors.blue;
      case TransactionStatus.failed:
        return AppColors.red;
    }
  }
}
