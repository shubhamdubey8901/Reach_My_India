import 'package:flutter/material.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class LoadingOverlayView extends StatelessWidget {
  const LoadingOverlayView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Opacity(
          opacity: 0.4,
          child: Container(
            color: RmiColors.darkGreyColor,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        WidgetUtils.showLoadingIndicator(),
      ],
    );
  }
}
