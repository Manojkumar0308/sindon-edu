import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart';
import 'package:sindon_edu_app/utils/colors.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../dashboard/bloc/get_student_cubit.dart';
import '../../dashboard/bloc/get_students_states.dart';
import '../../dashboard/model/student_model.dart';
import '../../homework/bloc/homework_cubit.dart';
import '../../homework/bloc/homework_states.dart';
import '../../payment_history/bloc/payment_fee_cubit.dart';
import '../../payment_history/bloc/payment_fee_states.dart';
import '../../payment_history/model/payment_fee_model.dart';
import '../../utils/helper_methods.dart';
import '../../utils/image_string.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';
import '../../widgets/empty_widget.dart';

class FeeReminder extends StatefulWidget {
  const FeeReminder({super.key});

  @override
  State<FeeReminder> createState() => _FeeReminderState();
}

class _FeeReminderState extends State<FeeReminder>
    with TickerProviderStateMixin {
  late AnimationController _itemController;

  final List<StudentModel> students = dummyStudents;

  final Map<String, dynamic> studentFeeApi = {
    "status": true,
    "message": "Fee details fetched successfully",
    "data": {
      "parentId": 1001,
      "parentName": "Mr. Rajesh Sharma",

      "children": [
        {
          "studentId": 501,
          "studentName": "Aarav Sharma",
          "class": "9C",
          "section": "C",
          "rollNo": 23,
          "academicYear": "2025-26",
          "profilePicUrl": "https://randomuser.me/api/portraits/men/32.jpg",

          "feeSummary": {
            "totalFee": "54000",
            "paidAmount": "36000",
            "pendingAmount": "18000",
            "pending": "2",
          },

          // 🔹 MONTH WISE FEES
          "monthlyFees": [
            {
              "month": "May 2025",
              "amount": "6000",
              "dueDate": "2025-05-10",
              "status": "pending",
            },
            {
              "month": "June 2025",
              "amount": "6000",
              "dueDate": "2025-06-10",
              "status": "pending",
            },
          ],
        },

        {
          "studentId": 502,
          "studentName": "Anaya Sharma",
          "class": "7A",
          "section": "A",
          "rollNo": 11,
          "academicYear": "2025-26",
          "profilePicUrl": "https://randomuser.me/api/portraits/women/44.jpg",

          "feeSummary": {
            "totalFee": "48000",
            "paidAmount": "24000",
            "pendingAmount": "24000",
            "pending": "1",
          },

          "monthlyFees": [
            {
              "month": "June 2025",
              "amount": "4000",
              "dueDate": "2025-06-12",
              "status": "pending",
            },
          ],
        },

        {
          "studentId": 503,
          "studentName": "Vivaan Sharma",
          "class": "5B",
          "section": "B",
          "rollNo": 7,
          "academicYear": "2025-26",
          "profilePicUrl": "https://randomuser.me/api/portraits/men/12.jpg",

          "feeSummary": {
            "totalFee": "36000",
            "paidAmount": "30000",
            "pendingAmount": "6000",
            "pending": "5",
          },

          "monthlyFees": [
            {
              "month": "April 2025",
              "amount": "3000",
              "dueDate": "2025-04-15",
              "status": "pending",
            },
            {
              "month": "May 2025",
              "amount": "3000",
              "dueDate": "2025-05-15",
              "status": "pending",
            },
            {
              "month": "June 2025",
              "amount": "3000",
              "dueDate": "2025-06-15",
              "status": "pending",
            },
            {
              "month": "July 2025",
              "amount": "3000",
              "dueDate": "2025-07-10",
              "status": "pending",
            },
            {
              "month": "August 2025",
              "amount": "3000",
              "dueDate": "2025-08-10",
              "status": "pending",
            },
          ],
        },
      ],
    },
  };

  @override
  void initState() {
    super.initState();

    _itemController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _itemController.forward();
  }

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocBuilder<GetStudentCubit, GetStudentsStates>(
      builder: (context, state) {
        if (state is GetStudentSuccessState) {




          final student = state.students[state.selectedIndex];
          context.read<PaymentFeeCubit>().getPaymentFee(
            context: context,
            stuSessId: student.studentSessionId,
          );
          return RefreshIndicator(
            onRefresh: () async {

              context.read<PaymentFeeCubit>().getPaymentFee(
                context: context,
                stuSessId: student.studentSessionId,
              );
            },
            child: Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.white,
                centerTitle: true,
                title: CustomText(
                  text: 'Fee Reminder',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                actions: [
                  InkWell(
                    onTap: () {
                      openWardBottomSheet(
                        context,
                        state.students,
                        state.selectedIndex,
                        (index) {
                          context.read<GetStudentCubit>().selectStudent(index);
                        },
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 10.0),
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.white,
                        child: CircleAvatar(
                          radius: 19,
                          backgroundImage: NetworkImage(student.photo ?? ''),
                          onBackgroundImageError: (_, __) {
                            Icon(Icons.person, size: 22);
                          },
                          child:
                              (student.photo == null || student.photo!.isEmpty)
                              ? const Icon(Icons.person, size: 22)
                              : null,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              body: SafeArea(
                child: BlocBuilder<PaymentFeeCubit, PaymentFeeStates>(
                  builder: (context, state) {
                    final bool isLoading = state is PaymentFeeLoadingState;

                    if (state is PaymentFeeLoadingState) {
                      return SizedBox(
                        height: size.height,
                        child: Skeletonizer(
                          enabled: true,
                          enableSwitchAnimation: true,
                          child: ListView.separated(
                            padding: const EdgeInsets.all(15),
                            itemCount: 10,
                            itemBuilder: (_, index) {
                              return FeeReminderWidget(
                                size: size,
                                month: 'Loading',
                                date: '2026-01-01',
                                status: 'PENDING',
                                totalPayableAmount: 0,
                              );
                            },
                            separatorBuilder: (_, __) => const SizedBox(height: 10),
                          ),
                        ),
                      );
                    }

                    if (state is PaymentFeeErrorState) {
                      return SizedBox(
                        height: size.height * 0.7,
                        child: Center(
                          child: EmptyWidget(
                            size: size,
                            student: student,
                            text: state.err,
                            image: AppImages.error,
                            onTap: () {
                              context.read<PaymentFeeCubit>().getPaymentFee(
                                context: context,
                                stuSessId: student.studentSessionId,
                              );
                            },
                          ),
                        ),
                      );
                    }
                    if (state is PaymentFeeSuccessState) {
                      final result = state.feesModel;
                    final List<PendingFeeList> response =  result.pendingFeeList??[];
                    if(response.isEmpty){
                      return SizedBox(
                        height: size.height * 0.7,
                        child: Center(
                          child: EmptyWidget(
                            size: size,
                            student: student,
                            text: 'No pending fee data available',
                            image: AppImages.error,
                            onTap: () {
                              context
                                  .read<PaymentFeeCubit>()
                                  .getPaymentFee(
                                context: context,
                                stuSessId: student.studentSessionId,
                              );
                            },
                          ),
                        ),
                      );
                    }
                      return Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 20.0),
                            child: CommonCard(
                              width: size.width,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        CustomText(
                                          text: 'Payment Reminder',
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        SizedBox(height: 4),
                                        CustomText(
                                          text:
                                              'You have ${response.length} pending fees',
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.grey,
                                        ),
                                        SizedBox(height: 25),
                                        CustomText(
                                          text: 'Total Pending Amount',
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        SizedBox(height: 4),
                                        CustomText(
                                          text:
                                              '₹${student.totalPendingFee}',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.red,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 20),
                                  Image.asset(
                                    'assets/images/fee_reminder_menu.png',
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 15),
                          CustomText(
                            text: 'Pending Fees',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(height: 8),
                          Expanded(
                            child: Container(
                              color: Colors.white,
                              child: ListView.separated(
                                physics: AlwaysScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (_, index) {
                                  return AnimatedMenuItem(
                                    index: index,
                                    totalItems: response.length,
                                    controller: _itemController,
                                    child: FeeReminderWidget(size: size, month: response[index]
                                        .month ??
                                        'N/A',date:response[index].dueDate ,status: response[index]
                                        .status  ,totalPayableAmount: response[index].totalPayable,onTap: (){
                                      context.push(
                                        RoutesName.feeDetail,
                                        extra: response[index],
                                      );
                                    },),
                                  );
                                },
                                separatorBuilder: (_, index) =>
                                    SizedBox(height: 5),
                                itemCount: response.length,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                    }
                    return SizedBox.shrink();
                  },
                ),
              ),
            ),
          );
        }
        return SizedBox.shrink();
      },
    );
  }
}

class FeeReminderWidget extends StatelessWidget {
  const FeeReminderWidget({
    super.key,
    required this.size,
    this.month, this.date, this.status, this.totalPayableAmount, this.onTap,
  });

  final Size size;
  final String? month;
  final String? date;
  final String? status;
  final int? totalPayableAmount;
  final VoidCallback? onTap;




  @override
  Widget build(BuildContext context) {
    return CommonCard(
      width: size.width,
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.start,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    CustomText(
                      text:month??'N/A',

                      fontSize: 16,
                      fontWeight:
                          FontWeight.w600,
                      maxLines: 1,
                      overflow: TextOverflow
                          .ellipsis,
                    ),
                    SizedBox(height: 4),
                    CustomText(
                      text:
                          'Due: ${formatDateToReadable(date)}',
                      fontSize: 14,
                      fontWeight:
                          FontWeight.w500,
                      color: Colors.grey,
                      maxLines: 1,
                      overflow: TextOverflow
                          .ellipsis,
                    ),
                    SizedBox(height: 10),
                    Skeleton.leaf(
                      child: Container(
                        width:
                            size.width * 0.18,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius:
                              BorderRadius.circular(
                                15,
                              ),
                        ),
                        child: Padding(
                          padding:
                              const EdgeInsets.symmetric(
                                vertical: 2.0,
                              ),
                          child: Center(
                            child: CustomText(
                              text:
                                 status??
                                  'PENDING',
                              fontSize: 11,
                              fontWeight:
                                  FontWeight
                                      .w600,
                              color:
                                  Colors.white,
                              maxLines: 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                'assets/images/fee_reminder.png',
                height: 80,
              ),
            ],
          ),

          Divider(),
          Row(
            mainAxisAlignment:
                MainAxisAlignment.start,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    CustomText(
                      text: 'Amount',
                      fontSize: 14,
                      fontWeight:
                          FontWeight.w600,
                    ),
                    // SizedBox(height: 4),
                    CustomText(
                      text:
                          ' ₹$totalPayableAmount',
                      fontSize: 13,
                      fontWeight:
                          FontWeight.w700,
                      color: Colors.grey,
                      maxLines: 1,
                      overflow: TextOverflow
                          .ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 15),
              Skeleton.leaf(
                child: InkWell(
                  onTap: onTap,
                  child: Container(
                    width: size.width * 0.25,
                    height: 32,
                    decoration: BoxDecoration(
                      color:
                          AppColors.shineBlue,
                      borderRadius:
                          BorderRadius.circular(
                            5,
                          ),
                    ),
                    child: Padding(
                      padding:
                          const EdgeInsets.symmetric(
                            vertical: 4.0,
                          ),
                      child: Center(
                        child: CustomText(
                          text: 'Pay Now',
                          fontSize: 13,
                          fontWeight:
                              FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CommonCard extends StatelessWidget {
  const CommonCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius,
    this.backgroundColor,
    this.showShadow = true,
    this.onTap,
    required this.width,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final Color? backgroundColor;
  final bool showShadow;
  final VoidCallback? onTap;
  final double width;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: width,
      padding: padding ?? const EdgeInsets.all(14),
      margin: margin ?? const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        borderRadius: BorderRadius.circular(borderRadius ?? 12),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ]
            : [],
      ),
      child: child,
    );

    if (onTap == null) return card;

    return InkWell(
      borderRadius: BorderRadius.circular(borderRadius ?? 12),
      onTap: onTap,
      child: card,
    );
  }
}
