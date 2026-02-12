import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../utils/colors.dart';
import '../utils/router/router_name/router_name.dart';
import 'customText.dart';

class MenuCard extends StatelessWidget {
  const MenuCard({
    super.key,
    required this.text,
    required this.count,
    required this.image,
    this.height = 65,
    this.width = 65,
  });

  final String text;
  final String count;
  final String image;
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        switch (text) {
          case 'Home Work':
            context.push(RoutesName.homeWorkView);
            break;
          case 'Notifications':
            context.push(RoutesName.notifications);
            break;
          case 'Fee Reminder':
            context.push(RoutesName.feeReminder);
            break;
          case 'Update/Circulars':
            context.push(RoutesName.circulars);
            break;
          case 'Live Class':
            context.push(RoutesName.liveClass);
            break;
          case 'Refer Our School':
            context.push(RoutesName.referSchool);
            break;
          case 'Attendance':
            context.push(RoutesName.attendance);
            break;
          case 'Syllabus':
            context.push(RoutesName.syllabus);
            break;
          case 'Transactions':
            context.push(RoutesName.transactionHistory);
            break;
          default:
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('No route found')));
        }
      },
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: ClipOval(
                    child: Image.asset(image, fit: BoxFit.contain),
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: CustomText(
                  text: text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const SizedBox(width: 8),
              Visibility(
                visible: (text == "Attendance" || text == "Syllabus")
                    ? false
                    : true,
                child: Skeleton.leaf(
                  child: Container(
                    height: 20,
                    width: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.shineBlue,
                    ),
                    child: Center(
                      child: CustomText(
                        text: count,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15),
              Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
