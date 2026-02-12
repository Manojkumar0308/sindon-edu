import 'package:flutter/material.dart';

import 'customText.dart';

class AttendanceSummaryCard extends StatelessWidget {
  const AttendanceSummaryCard({super.key, required this.summary});
  final Map<String, int> summary;

  @override
  Widget build(BuildContext context) {
    final total = summary['total']!;
    final percent = total == 0
        ? 0
        : ((summary['present']! / total) * 100).round();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Monthly Attendance Summary",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 15),

          /// COUNTS
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(child: _summaryItem("Present", summary['present']!, Colors.green)),
              SizedBox(width: 5,),
              Expanded(child: _summaryItem("Absent", summary['absent']!, Colors.red)),
              SizedBox(width: 5,),
              Expanded(child: _summaryItem("Leave", summary['leave']!, Colors.orange)),
            ],
          ),

          const SizedBox(height: 15),

          /// PERCENTAGE BAR
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Attendance : $percent%",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: percent / 100,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade200,
                  color: percent >= 75 ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryItem(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: color,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max, // 🔥 important
        children: [

          /// 🔹 COUNT CIRCLE (FIXED)
          Container(
            height: 25,
            width: 25,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            alignment: Alignment.center,
            child: Text(
              "$count",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: color,
              ),
              maxLines: 1,
            ),
          ),

          const SizedBox(width: 6),


          Expanded(
            child: CustomText(
              text: label,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

}
