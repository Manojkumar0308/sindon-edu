import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'customText.dart';

class InfoItem extends StatelessWidget {
  const InfoItem({super.key, required this.context, required this.title, required this.value});
 final BuildContext context; final String title;final String value;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: title, fontSize: 14, fontWeight: FontWeight.w600),
        const SizedBox(height: 4),
        Container(

          child: CustomText(
            text: value,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade500,overflow: TextOverflow.ellipsis,maxLines: 2,
          ),
        ),
      ],
    );
  }
}
