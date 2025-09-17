import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:reachmyindia_repo/utils/app_colors.dart';
import 'package:reachmyindia_repo/utils/widget_utils.dart';

class PaymentMethodTile extends StatelessWidget {
  final String title;
  final String iconPath;
  final bool selected;
  final VoidCallback onTap;

  const PaymentMethodTile({
    super.key,
    required this.title,
    required this.iconPath,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
     onTap: () => onTap(),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5,horizontal: 5),
        height: 60,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              width: selected ? 2: 1,
                color:
                    selected ? RmiColors.primaryColor : RmiColors.borderColor)),
        child: ListTile(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(
                  color:
                      selected ? RmiColors.primaryColor : RmiColors.borderColor)),
          trailing: SvgPicture.asset(
            iconPath,
            placeholderBuilder: (_) => const CircularProgressIndicator(),
            height: 30,
            width: 30,
          ),
          title: WidgetUtils.text(
              title: title,
              textAlign: TextAlign.justify,
              textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: RmiColors.fontDarkGrey,
                  fontSize: 14,
                  fontWeight: FontWeight.w700)),
          /* trailing: Radio<bool>(
            value: true,
            groupValue: selected,
            onChanged: (_) => onTap(),
          ),*/
        ),
      ),
    );
  }
}
