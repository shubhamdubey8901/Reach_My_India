import 'package:flutter/material.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class HelpUsToImproveView extends StatelessWidget {
  const HelpUsToImproveView({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
      appbar: WidgetUtils.rmiPreferredSizeWidget(context: context,
          title: Labels.helpUsToImprove, automaticallyImplyLeading: true),
      body: Center(child: WidgetUtils.text(title: 'HelpUsToImprove')),
    );
  }
}
