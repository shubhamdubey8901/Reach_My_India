import 'package:flutter/material.dart';
import 'package:reachmyindia_repo/utils/constants.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class FaqView extends StatelessWidget {
  const FaqView({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetUtils.rmiScaffold(
      appbar: WidgetUtils.rmiPreferredSizeWidget(context: context,
          title: Labels.faq, automaticallyImplyLeading: true),
      body: Center(child: WidgetUtils.text(title: 'FAQ')),
    );
  }
}
