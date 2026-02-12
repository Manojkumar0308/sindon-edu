import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/payment_history/model/payment_fee_model.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import '../../utils/colors.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/dotted_divider.dart';

class PaymentDetail extends StatelessWidget {
  const PaymentDetail({
    super.key,
    required this.invoice,
    required this.feeHeads,
    required this.feesModel,
  });

  final InvoiceHistory invoice;
  final List<FeeHead> feeHeads;
  final FeesModel feesModel;

  @override
  Widget build(BuildContext context) {
    final List<FeeHead> feeSummary = feeHeads;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: 'Payment Detail',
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
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------------- STUDENT DETAIL ----------------
            _sectionTitle("Student Detail"),
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 30,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      color: AppColors.shineBlue,
                    ),
                    child: Center(
                      child: CustomText(
                        text: 'Ward Detail',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  _row(
                    "Student Name",
                    '${feesModel.firstName} ${feesModel.lastName}',
                  ),
                  _row(
                    "Class",
                    '${feesModel.className}-${feesModel.sectionName}',
                  ),
                  _row("Session", '${feesModel.sessionName}'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// ---------------- PAYMENT SUMMARY ----------------
            _sectionTitle("Payment Summary"),
            _card(
              child: Column(
                children: [
                  Container(
                    height: 30,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      color: AppColors.shineBlue,
                    ),
                    child: Center(
                      child: CustomText(
                        text: 'Fee Summary',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  ...feeSummary.map(
                    (e) => Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25.0,
                        vertical: 5,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            text: e.headName ?? 'N/A',
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),

                          CustomText(
                            text: "₹${e.totalPaid}",
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 25.0,
                      right: 25,
                      top: 5,
                    ),
                    child: DottedDivider(color: Colors.grey.shade400),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25.0,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomText(
                          text: "Total Paid",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        CustomText(
                          text: "₹${invoice.totalPaid}",
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// ---------------- PAYMENT DETAIL ----------------
            _sectionTitle("Payment Details"),
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 30,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      color: AppColors.shineBlue,
                    ),
                    child: Center(
                      child: CustomText(
                        text: 'Detail Summary',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: _row(
                                "Total Payable",
                                '₹${invoice.totalPayable}',
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(height: 15, width: 1, color: Colors.grey),
                            SizedBox(width: 10),
                            Expanded(
                              child: _row(
                                "Due Amount",
                                '₹${invoice.remaining}',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _row(
                          "Payment Date",
                          formatDateToReadable(invoice.paidDate),
                        ),
                        _row("Receipt No", invoice.invoiceNo ?? 'N/A'),
                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 2,
                    ),
                    child: _row(
                      "Payment Type",
                      invoice.status??'N/A',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 15, vertical: 5),
          child: SizedBox(
            width: double.infinity,
            height: 45,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.shineBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {},
              child: CustomText(
                text: "Download Receipt",
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// ---------------- COMMON WIDGETS ----------------

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: CustomText(text: title, fontSize: 15, fontWeight: FontWeight.w600),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: child,
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: title, fontSize: 13, fontWeight: FontWeight.w600),

          CustomText(
            text: value,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.end,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
