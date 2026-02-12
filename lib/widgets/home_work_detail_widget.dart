import 'package:flutter/material.dart';

import 'customText.dart';

class HomeWorkDetailWidget extends StatelessWidget {
  const HomeWorkDetailWidget({super.key, required this.title, required this.desc,this.icon,this.titleColor,this.descColor});
  final String title;
  final String desc;
  final Icon? icon;
  final Color? titleColor;
  final Color? descColor;
  @override
  Widget build(BuildContext context) {
    return Container(

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            // mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: CustomText(
                  text: title,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: titleColor ?? Colors.grey,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 5),
             icon?? Icon(Icons.edit,color: Colors.grey,size: 18,),
            ],
          ),
          SizedBox(height: 8,),
          CustomText(text: desc,fontSize: 14,fontWeight: FontWeight.w600,color:descColor?? Colors.black,overflow: TextOverflow.ellipsis,),
        ],
      ),
    );
  }
}
