import 'package:flutter/material.dart';

import '../../core/helpers/helpers.dart';
import 'buttons/plain_button.dart';
import 'loading/app_loading_indicator.dart';

class StatusWrapper extends StatelessWidget {
  final bool isInitial;
  final bool isLoading;
  final bool isError;
  final bool isSuccess;
  final VoidCallback? retryFunction;
  final String? errorMessage;
  final Widget child;
  final bool showLoadingIndicatorWhenInitial;
  final Widget? loadingWidget;
  final Widget? errorWidget;

  const StatusWrapper({
    super.key,
    required this.child,
    this.isInitial = true,
    this.isLoading = false,
    this.isError = false,
    this.isSuccess = false,
    this.showLoadingIndicatorWhenInitial = true,
    this.retryFunction,
    this.errorMessage,
    this.loadingWidget,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (isSuccess) {
      return child;
    }

    if (isInitial && showLoadingIndicatorWhenInitial) {
      return Center(child: AppLoadingIndicator());
    }

    if (isLoading) {
      return loadingWidget ?? Center(child: AppLoadingIndicator());
    }

    if (isError) {
      return errorWidget ??
          Column(
            spacing: 20,
            children: [
              Text(
                errorMessage ?? "",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: AppHelpers.getScreenWidth(context) * 0.8,
                ),
                child: PlainButton(onTap: retryFunction, buttonText: 'Retry'),
              ),
            ],
          );
    }

    return const SizedBox.shrink();
  }
}
