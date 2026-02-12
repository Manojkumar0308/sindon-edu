import 'package:flutter/material.dart';

import '../dashboard/model/get_student_model.dart';
import '../utils/colors.dart';
import 'customText.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget({
    super.key,
    required this.size,
    required this.student,
    required this.text,
    required this.image,
    this.onTap,
  });

  final Size size;
  final GetStudentData? student;
  final String text;
  final String image;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height * 0.5,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,

          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: size.height * 0.28,
              width: size.width * 0.6,
            ),
            const SizedBox(height: 10),
            CustomText(
              text: text,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.refresh, color: AppColors.shineBlue),
                SizedBox(width: 4),
                TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: onTap,
                  child: CustomText(
                    text: 'Retry',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.shineBlue,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
