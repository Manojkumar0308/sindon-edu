import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/payment_history/model/payment_fee_model.dart';
import 'package:sindon_edu_app/utils/colors.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import 'package:sindon_edu_app/widgets/custom_buttons.dart';

import '../../utils/router/router_name/router_name.dart';
import '../../widgets/animation_menu.dart';

class FeeDetail extends StatefulWidget {
  const FeeDetail({super.key, required this.feeData});

  final PendingFeeList feeData;

  @override
  State<FeeDetail> createState() => _FeeDetailState();
}

class _FeeDetailState extends State<FeeDetail> {
  bool isFullSelected = false;
  bool isPartialSelected = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: 'Fee Detail',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: InkWell(
              onTap: () {
                context.push(RoutesName.notifications);
              },
              child: Icon(LucideIcons.bell),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ScrollFadeIn(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔹 TOP CARD
                _topCard(size),

                const SizedBox(height: 24),

                CustomText(
                  text: 'Pending Fees',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),

                const SizedBox(height: 12),

                /// 🔹 PAYMENT CARD
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: _cardDecoration(),
                  child: Column(
                    children: [
                      /// FULL PAYMENT
                      InkWell(
                        onTap: () {
                          setState(() {
                            isFullSelected = true;
                            isPartialSelected = false;
                          });
                        },
                        child: _optionTile(
                          title: 'Make Full Payment',
                          amount: '₹${widget.feeData.totalPayable}',
                          isSelected: isFullSelected,
                        ),
                      ),

                      const SizedBox(height: 18),

                      /// PARTIAL PAYMENT
                      InkWell(
                        onTap: () {
                          setState(() {
                            isPartialSelected = true;
                            isFullSelected = false;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CustomText(
                                    text: 'Pay Partial Amount',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  _greenCheck(isPartialSelected),
                                ],
                              ),

                              const SizedBox(height: 10),
                              TextField(
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.zero,
                                  hintText: 'Enter amount',
                                  prefixIcon: const Icon(
                                    Icons.currency_rupee,
                                    size: 18,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 15, bottom: 5),
          child: CustomButton(
            color: AppColors.shineBlue,
            borderRadius: 5,
            child: CustomText(
              text: 'Pay Now',
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Widgets below

  Widget _topCard(Size size) {
    return Container(
      width: size.width,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: widget.feeData.month??'N/A',
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoItem(
                'Pending Amount',
                '₹${widget.feeData.pendingAmount}',
                valueColor: Colors.red,
              ),
              _infoItem('Due Date', formatDateToReadable(widget.feeData.dueDate)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _optionTile({
    required String title,
    required String amount,
    required bool isSelected,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      text: title,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    _greenCheck(isSelected),
                  ],
                ),
                const SizedBox(height: 4),
                CustomText(text: amount, fontSize: 13),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _greenCheck(bool show) {
    return show
        ? Container(
            height: 18,
            width: 18,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.green,
            ),
            child: const Icon(Icons.check, size: 14, color: Colors.white),
          )
        : Container(
            height: 18,
            width: 18,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              shape: BoxShape.circle,
            ),
          );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 12,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }

  Widget _infoItem(
    String title,
    String value, {
    Color valueColor = Colors.black,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: title, fontSize: 13, color: Colors.grey),
        const SizedBox(height: 4),
        CustomText(
          text: value,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: valueColor,
        ),
      ],
    );
  }
}
