import 'package:flutter/material.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';

import '../refer_school/view/refer_school.dart';
import '../utils/colors.dart';
import 'customText.dart';

class GenderOption extends StatelessWidget {
  final String label;
  final bool isSelected;
  final Gender gender;
  final VoidCallback onTap;

  const GenderOption({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap, required this.gender,
  });
  IconData get _icon {
    switch (gender) {
      case Gender.Male:
        return Icons.male_outlined;
      case Gender.Female:
        return Icons.female_outlined;
      case Gender.Other:
        return Icons.transgender_outlined;
    }
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(border: Border.all(color:isSelected?AppColors.shineBlue: AppColors.borderColor,),borderRadius: BorderRadius.circular(5)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0,vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [

              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color:isSelected?AppColors.shineBlue:AppColors.borderColor,

                  ),
                  color:isSelected?AppColors.shineBlue:AppColors.borderColor,
                ),
                child: Center(
                 child: Icon(
                    _icon,
                    color:isSelected?AppColors.white: Colors.grey,
                    size: 20,
                  ),
                ),

              ),

               SizedBox(width: size.width*0.02),

              Flexible(
                child: CustomText(
                  text: label,
                  fontSize: responsiveFont(context, 14),
                  fontWeight: FontWeight.w600,
                  maxLines: 1,overflow: TextOverflow.fade,
                ),
              ),


            ],
          ),
        ),
      ),
    );
  }
}
