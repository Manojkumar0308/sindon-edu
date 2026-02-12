import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/dashboard/bloc/get_student_cubit.dart';
import 'package:sindon_edu_app/dashboard/bloc/get_students_states.dart';
import 'package:sindon_edu_app/payment_history/bloc/payment_fee_cubit.dart';
import 'package:sindon_edu_app/payment_history/bloc/payment_fee_states.dart';
import 'package:sindon_edu_app/payment_history/model/payment_fee_model.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/utils/image_string.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import 'package:sindon_edu_app/widgets/empty_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../homework/bloc/homework_cubit.dart';
import '../../homework/bloc/homework_states.dart';
import '../../utils/colors.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/info_item.dart';

class PaymentHistoryView extends StatefulWidget {
  const PaymentHistoryView({super.key});

  @override
  State<PaymentHistoryView> createState() => _PaymentHistoryViewState();
}

class _PaymentHistoryViewState extends State<PaymentHistoryView>
    with TickerProviderStateMixin {
  late AnimationController _itemController;

  @override
  void initState() {
    _itemController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _itemController.forward();
    super.initState();
  }

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocConsumer<GetStudentCubit, GetStudentsStates>(
      builder: (context, state) {
        if (state is GetStudentSuccessState) {
          if (state.students.isEmpty ||
              state.selectedIndex >= state.students.length) {
            return Scaffold(
              backgroundColor: Colors.white,

              appBar: AppBar(backgroundColor: Colors.white),
              body: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/images/no_data.png',
                        height: size.height * 0.28,
                        width: size.width * 0.6,
                      ),
                      const SizedBox(height: 10),
                      Flexible(
                        child: CustomText(
                          text:
                              'There are no wards available at moment please add your ward by clicking on add ward button',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,

                          color: Colors.grey,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: () {
                          context.push(RoutesName.admsnForm);
                        },
                        child: CustomText(
                          text: 'Add Ward',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.shineBlue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          final student = state.students[state.selectedIndex];
          return Scaffold(
            extendBodyBehindAppBar: true,

            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              centerTitle: true,
              title: CustomText(
                text: 'Payment Fee',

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
                        child: student.photo!.isEmpty
                            ? const Icon(Icons.person, size: 22)
                            : null,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            body: SafeArea(
              child: BlocBuilder<GetStudentCubit, GetStudentsStates>(
                builder: (context, state) {
                  if (state is GetStudentSuccessState) {
                    final student = state.students[state.selectedIndex];
                    context.read<PaymentFeeCubit>().getPaymentFee(
                      context: context,
                      stuSessId: student.studentSessionId,
                    );
                    return Column(
                      children: [
                        SizedBox(height: 20),
                        // student.dueFee != null && student.dueFee! > 0
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Container(
                            width: size.width,
                            decoration: BoxDecoration(
                              color: AppColors.shineBlue, // blue container
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: const EdgeInsets.all(15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text:
                                          '${student.firstName} ${student.lastName}',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    CustomText(
                                      text:
                                          '${student.className}-${student.sectionName}',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white70,
                                    ),
                                    CustomText(
                                      text:
                                          'Due Amount: ₹${student.totalPendingFee}',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white70,
                                    ),
                                  ],
                                ),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: AppColors.shineBlue,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  onPressed: () {
                                    // pay now action
                                  },
                                  child: CustomText(
                                    text: 'Pay Now',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.shineBlue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Expanded(
                          child: BlocBuilder<PaymentFeeCubit, PaymentFeeStates>(
                            builder: (context, state) {
                              if (state is PaymentFeeLoadingState) {
                                return Skeletonizer(
                                  enableSwitchAnimation: true,
                                  enabled: true,
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    physics: BouncingScrollPhysics(),
                                    itemBuilder: (_, index) {
                                      return AnimatedMenuItem(
                                        index: index,
                                        totalItems: 15,
                                        controller: _itemController,
                                        child: _paymentHistoryCard(
                                          null,
                                          null,
                                          onTap: () {},
                                        ),
                                      );
                                    },
                                    separatorBuilder: (_, index) {
                                      return SizedBox(height: 12);
                                    },
                                    itemCount: 15,
                                  ),
                                );
                              }
                              if (state is PaymentFeeErrorState) {
                                return SizedBox(
                                  height: size.height * 0.5,
                                  child: Center(
                                    child: EmptyWidget(
                                      size: size,
                                      student: student,
                                      text: state.err,
                                      image: AppImages.error,
                                      onTap: () {
                                        context
                                            .read<PaymentFeeCubit>()
                                            .getPaymentFee(
                                              context: context,
                                              stuSessId:
                                                  student.studentSessionId,
                                            );
                                      },
                                    ),
                                  ),
                                );
                              }
                              if (state is PaymentFeeSuccessState) {
                                final result = state.feesModel;
                                final List<InvoiceHistory> invoiceList =
                                    result.invoiceHistory ?? [];
                                if (invoiceList.isEmpty) {
                                  return SizedBox(
                                    height: size.height * 0.5,
                                    child: Center(
                                      child: EmptyWidget(
                                        size: size,
                                        student: student,
                                        text: 'No pay fee history available',
                                        image: AppImages.error,
                                        onTap: () {
                                          context
                                              .read<PaymentFeeCubit>()
                                              .getPaymentFee(
                                                context: context,
                                                stuSessId:
                                                    student.studentSessionId,
                                              );
                                        },
                                      ),
                                    ),
                                  );
                                }
                                return ListView.separated(
                                  shrinkWrap: true,
                                  physics: BouncingScrollPhysics(),
                                  itemBuilder: (_, index) {
                                    return AnimatedMenuItem(
                                      index: index,
                                      totalItems: invoiceList.length,
                                      controller: _itemController,
                                      child: _paymentHistoryCard(
                                        invoiceList[index],
                                        result,
                                        onTap: () {
                                          context.push(
                                            RoutesName.paymentDetail,
                                            extra: {
                                              'invoice': invoiceList[index],
                                              'feeHeads':
                                                  invoiceList[index].feeHeads,
                                              'feeModel': result,
                                            },
                                          );
                                        },
                                      ),
                                    );
                                  },
                                  separatorBuilder: (_, index) {
                                    return SizedBox(height: 12);
                                  },
                                  itemCount: invoiceList.length,
                                );
                              }
                              return SizedBox.shrink();
                            },
                          ),
                        ),
                      ],
                    );
                  }
                  return SizedBox.shrink();
                },
              ),
            ),
          );
        }
        return SizedBox.shrink();
      },
      listener: (BuildContext context, GetStudentsStates state) {
        if (state is GetStudentErrorState) {
          final rootContext = Navigator.of(
            context,
            rootNavigator: true,
          ).context;

          WidgetsBinding.instance.addPostFrameCallback((_) {
            showErrorOverlay(rootContext, state.err);
          });
        }
      },
    );
  }

  Widget _paymentHistoryCard(
    InvoiceHistory? payments,
    FeesModel? model, {
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: payments?.status ?? 'N/A',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            CustomText(text: "Class- ", fontSize: 12),
                            CustomText(
                              text: '${model?.className}-${model?.sectionName}',
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            CustomText(text: "Receipt No- ", fontSize: 12),
                            CustomText(
                              text: "${payments?.invoiceNo}",
                              fontSize: 12,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(width: 5),
                            CustomText(
                              text: '|',
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey,
                            ),
                            SizedBox(width: 5),
                            Flexible(
                              child: CustomText(text: "Due - ", fontSize: 12),
                            ),
                            Flexible(
                              child: CustomText(
                                text: '₹${payments?.remaining}',
                                fontSize: 12,
                                color: Colors.grey,
                                maxLines: 1,
                                overflow: TextOverflow.fade,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(text: "Total Payable- ", fontSize: 12),
                            Expanded(
                              child: SizedBox(
                                child: CustomText(
                                  text: '₹${payments?.totalPayable}',
                                  fontSize: 12,
                                  color: Colors.grey,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 35,
                    width: 35,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade200),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.north_east,
                        color: AppColors.shineBlue,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: "Date- ${formatDateToReadable(payments?.paidDate)}",
                  fontSize: 13,

                  fontWeight: FontWeight.w600,
                ),
                CustomText(
                  text: "₹${payments?.totalPaid}",
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Skeleton.leaf(
                    child: InkWell(
                      onTap: onTap,
                      child: Container(
                        height: 35,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: AppColors.shineBlue,
                            width: 1.5,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.visibility,
                              color: AppColors.shineBlue,
                              size: 16,
                            ),
                            SizedBox(width: 5),
                            CustomText(
                              text: 'View',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.shineBlue,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Skeleton.leaf(
                    child: Container(
                      height: 35,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.shineBlue,
                        borderRadius: BorderRadius.all(Radius.circular(6)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.download,
                            color: Colors.white,
                            size: 18,
                          ),
                          SizedBox(width: 5),
                          CustomText(
                            text: 'Download',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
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
