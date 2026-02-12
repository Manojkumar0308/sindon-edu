import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/payment_history/model/payment_fee_model.dart';

import '../dashboard/model/get_student_model.dart';
import '../dashboard/model/student_model.dart';
import '../utils/colors.dart';
import '../utils/router/router_name/router_name.dart';
import 'customText.dart';

class StudentDetailCard extends StatelessWidget {
  final GetStudentData student;

  const StudentDetailCard({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoItem(
                      context,
                      'Name',
                      ' ${student.firstName} ${student.lastName}',
                    ),
                    SizedBox(height: 12),
                    _infoItem(context, 'Date of Birth', '${student.dob}'),
                  ],
                ),
              ),
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _infoItem(
                      context,
                      'Class',
                      '${student.className}-${student.sectionName}',
                    ),
                    SizedBox(height: 12),
                    _infoItem(
                      context,
                      'Admission No',
                      '${student.admissionNo}',
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: _infoItem(
                      context,
                      'Last Paid',
                      (student.lastFeeMonth!.isEmpty ||
                              student.lastFeeMonth == null)
                          ? 'N/A'
                          : '${student.lastFeeMonth} ',
                    ),
                  ),

                  Container(height: 40, width: 1, color: Colors.grey.shade300),
                  SizedBox(width: 20),

                  Expanded(
                    child: _infoItem(
                      context,
                      'Due Fee',
                      '₹${student.totalPendingFee ?? 0}',
                    ),
                  ),
                  Flexible(
                    child: Visibility(
                      visible:
                          (student.totalPendingFee == null ||
                              student.totalPendingFee == 0)
                          ? false
                          : true,
                      child: InkWell(
                        onTap: () {
                          final pendingFee = PendingFeeList(
                            totalPayable: student.totalPendingFee,
                            month: student.lastFeeMonth,
                            pendingAmount: student.totalPendingFee,

                            dueDate: 'N/A',
                          );
                          // final map = {
                          //   "amount": student.totalPendingFee,
                          //   "dueDate": student.lastFeeMonth,
                          //   "month": student.lastFeeMonth,
                          // };
                          context.push(RoutesName.feeDetail, extra: pendingFee);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.shineBlue,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10.0,
                              vertical: 8,
                            ),
                            child: Center(
                              child: CustomText(
                                text: 'Pay Now',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoItem(BuildContext context, String title, String value) {
    final size = MediaQuery.of(context).size;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: title, fontSize: 14, fontWeight: FontWeight.w600),
        const SizedBox(height: 4),
        Container(
          width: size.width * 0.3,
          child: CustomText(
            text: value,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade500,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ),
      ],
    );
  }
}
