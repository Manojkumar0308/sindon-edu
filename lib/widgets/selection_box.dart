import 'package:flutter/material.dart';
import 'package:sindon_edu_app/utils/colors.dart';

class SelectionBox extends StatelessWidget {
  const SelectionBox({super.key, required this.value, this.color});
final String value;
final Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor, width: 1.3),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              value,
              style:  TextStyle(fontSize: 14, fontWeight: FontWeight.w600,color: color?? Colors.black),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18),
        ],
      ),
    );
  }
}
