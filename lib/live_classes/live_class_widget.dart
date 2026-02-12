import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../utils/colors.dart';
import '../utils/helper_methods.dart';
import '../widgets/customText.dart';
import 'model/live_classes_model.dart';

class LiveClassWidget extends StatelessWidget {
  const LiveClassWidget({super.key, required this.liveClasses});
  final LiveClass? liveClasses;

  void showJoinClassDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Title
                const Center(
                  child: CustomText(
                    text: 'Join Live Class',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 16),
                CustomText(
                  text: 'Joining Link',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 5),
                CustomText(
                  text:
                      liveClasses?.meetingLink ??
                      'https://meet.school.com/abc123',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.shineBlue,
                ),
                const SizedBox(height: 15),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: AppColors.borderColor),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        CustomText(
                          text: 'Joining Code:',
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                        SizedBox(width: 5),
                        CustomText(
                          text: liveClasses?.meetingCode ?? 'XXXXXX',
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                        Spacer(),
                        InkWell(
                          onTap: () {
                            Clipboard.setData(
                              ClipboardData(
                                text: liveClasses?.meetingCode ?? 'XXXXXX',
                              ),
                            );
                          },
                          child: const Icon(
                            Icons.copy,
                            size: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                CustomText(
                  text: "Date: ${getTextBeforeSpace(liveClasses?.fromTime)}",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(height: 5),
                CustomText(
                  text: "Time: ${getTextAfterSpace(liveClasses?.fromTime)}",
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),

                const SizedBox(height: 20),

                /// Join Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // for now close dialog
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Join',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Avatar
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
            child: Image.asset(
              'assets/images/live_class.png',

              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: CustomText(
                        text: liveClasses?.title ?? 'N/A',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),

                    CustomText(
                      text:
                          (liveClasses?.fromTime != null &&
                              liveClasses!.fromTime!.isNotEmpty)
                          ? getTextBeforeSpace(liveClasses!.fromTime)
                          : '',
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: CustomText(
                        text: 'Subject | ${liveClasses?.periodName ?? 'N/A'}',
                        fontSize: 14,
                        color: Colors.grey,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    // SizedBox(width: 15,),
                  ],
                ),
                Divider(),
                Row(
                  children: [
                    Expanded(
                      child: CustomText(
                        text: getTextAfterSpace(liveClasses?.fromTime),
                        fontSize: 14,
                        color: Colors.grey,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        showJoinClassDialog(context);
                      },
                      child: Skeleton.leaf(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Join Now',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
