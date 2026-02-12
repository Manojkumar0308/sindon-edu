import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:sindon_edu_app/widgets/customText.dart';

import '../../utils/router/router_name/router_name.dart';

class TransactionHistory extends StatefulWidget {
  const TransactionHistory({super.key});

  @override
  State<TransactionHistory> createState() => _TransactionHistoryState();
}

class _TransactionHistoryState extends State<TransactionHistory>
    with TickerProviderStateMixin {
  late AnimationController _itemController;
  Map<String, dynamic> transactionHistoryData = {
    "status": true,
    "message": "Transaction history fetched successfully",
    "data": [
      {
        "transaction_id": "TXN_100001",
        "payment_type": "Full Payment",
        "transaction_date": "15/01/2025",
        "transaction_amount": "4500",
        "status": "Success",
      },
      {
        "transaction_id": "TXN_100002",
        "payment_type": "Partial Payment",
        "transaction_date": "10/01/2025",
        "transaction_amount": 2000,
        "status": "Failed",
      },
      {
        "transaction_id": "TXN_100003",
        "payment_type": "Partial Payment",
        "transaction_date": "08/01/2025",
        "transaction_amount": "3000",
        "status": "Success",
      },
      {
        "transaction_id": "TXN_100004",
        "payment_type": "Partial Payment",
        "transaction_date": "05/01/2025",
        "transaction_amount": "1500",
        "status": "Pending",
      },
      {
        "transaction_id": "TXN_100005",
        "payment_type": "Full Payment",
        "transaction_date": "28/12/2024",
        "transaction_amount": "5000",
        "status": "Success",
      },
      {
        "transaction_id": "TXN_100006",
        "payment_type": "Partial Payment",
        "transaction_date": "20/12/2024",
        "transaction_amount": "1200",
        "status": "Failed",
      },
      {
        "transaction_id": "TXN_100007",
        "payment_type": "Full Payment",
        "transaction_date": "15/12/2024",
        "transaction_amount": "3500",
        "status": "Success",
      },
      {
        "transaction_id": "TXN_100008",
        "payment_type": "Partial Payment",
        "transaction_date": "10/12/2024",
        "transaction_amount": "800",
        "status": "Failed",
      },
    ],
  };

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'success':
        return Colors.green;
      case 'failed':
        return Colors.red;
      case 'pending':
        return Colors.amber;
      default:
        return Colors.grey;
    }
  }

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
    final List transactions = transactionHistoryData['data'];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: 'Transactions',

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
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.separated(
                physics: BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  return AnimatedMenuItem(
                    index: index,
                    totalItems: transactions.length,
                    controller: _itemController,
                    child: _transactionsCard(transactions[index]),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return Divider();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _transactionsCard(Map<String, dynamic> transactions) {
    return SizedBox(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Center(
                  child: Image.asset(
                    'assets/images/transactions.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    text: transactions['payment_type'],
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text: "Trans_id: ${transactions['transaction_id']}",
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      CustomText(
                        text: '₹${transactions['transaction_amount']}',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        text:
                            "Date: ${formatDateToReadable(transactions['transaction_date'])} ",
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Container(
                        height: 15,
                        width: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: getStatusColor(transactions['status']),
                        ),
                        child: Center(
                          child: CustomText(
                            text: '${transactions['status']}',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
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
      ),
    );
  }
}
