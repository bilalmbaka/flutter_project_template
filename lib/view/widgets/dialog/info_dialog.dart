import 'package:flutter/material.dart';
import 'package:wastemonie_mobile_app_v2/core/extensions/build_context_extension.dart';
import 'package:wastemonie_mobile_app_v2/core/style/app_colors.dart';
import 'package:wastemonie_mobile_app_v2/view/widgets/buttons/plain_button.dart';

class InfoDialog extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback onTapContinue;

  const InfoDialog({
    super.key,
    required this.title,
    required this.description,
    required this.onTapContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: 30,
            children: [
              Icon(Icons.info, size: 100, color: AppColors.primaryColor),

              Column(
                spacing: 20,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),

              PlainButton(
                onTap: onTapContinue,
                buttonText: context.loc.noInternetConnectionMessage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
