import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../dashboard/bloc/get_student_cubit.dart';
import '../../dashboard/bloc/get_students_states.dart';
import '../../dashboard/model/student_model.dart';
import '../../homework/bloc/homework_cubit.dart';
import '../../homework/bloc/homework_states.dart';
import '../../utils/colors.dart';
import '../../utils/helper_methods.dart';
import '../../widgets/attendance_piechart.dart';
import '../../widgets/attendance_summary_card.dart';
import '../../widgets/customText.dart';
import '../../widgets/info_item.dart';
import '../../widgets/student_attendance_calender.dart';

enum AttendanceStatus { select, present, absent, leave }

enum AttendanceValue { present, absent, leave }

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  DateTime? selectedMonth;

  final Map<String, dynamic> studentAttendanceApi = {
    "status": true,
    "message": "Attendance fetched successfully",
    "data": {
      "parentId": 1001,
      "parentName": "Mr. Rajesh Sharma",

      /// 🔹 CHILDREN LIST
      "children": [
        {
          "studentId": 501,
          "studentName": "Aarav Sharma",
          "class": "9C",
          "section": "C",
          "rollNo": 23,
          "academicYear": "2025-26",
          "profilePicUrl": "https://randomuser.me/api/portraits/men/32.jpg",
          "attendanceSummary": {
            "totalWorkingDays": 96,
            "present": 88,
            "absent": 5,
            "leave": 3,
            "percentage": 91.7,
          },
          "attendanceRecords": [
            /// 🔹 OCT 2025
            {"date": "2025-10-01", "status": "P"},
            {"date": "2025-10-02", "status": "P"},
            {"date": "2025-10-03", "status": "A"},
            {"date": "2025-10-04", "status": "P"},
            {"date": "2025-10-05", "status": "L"},

            /// 🔹 NOV 2025
            {"date": "2025-11-01", "status": "P"},
            {"date": "2025-11-02", "status": "P"},
            {"date": "2025-11-03", "status": "P"},
            {"date": "2025-11-04", "status": "A"},
            {"date": "2025-11-06", "status": "L"},

            /// 🔹 DEC 2025
            {"date": "2025-12-01", "status": "P"},
            {"date": "2025-12-02", "status": "P"},
            {"date": "2025-12-03", "status": "A"},
            {"date": "2025-12-04", "status": "P"},
            {"date": "2025-12-05", "status": "L"},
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
          "attendanceSummary": {
            "totalWorkingDays": 94,
            "present": 90,
            "absent": 2,
            "leave": 2,
            "percentage": 95.7,
          },
          "attendanceRecords": [
            /// 🔹 OCT 2025
            {"date": "2025-10-01", "status": "P"},
            {"date": "2025-10-02", "status": "P"},
            {"date": "2025-10-03", "status": "A"},
            {"date": "2025-10-04", "status": "P"},
            {"date": "2025-10-05", "status": "L"},

            /// 🔹 NOV 2025
            {"date": "2025-11-01", "status": "P"},
            {"date": "2025-11-02", "status": "P"},
            {"date": "2025-11-03", "status": "P"},
            {"date": "2025-11-04", "status": "A"},
            {"date": "2025-11-06", "status": "L"},

            /// 🔹 DEC 2025
            {"date": "2025-12-01", "status": "P"},
            {"date": "2025-12-02", "status": "P"},
            {"date": "2025-12-03", "status": "A"},
            {"date": "2025-12-04", "status": "P"},
            {"date": "2025-12-05", "status": "L"},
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
          "attendanceSummary": {
            "totalWorkingDays": 92,
            "present": 85,
            "absent": 4,
            "leave": 3,
            "percentage": 92.4,
          },
          "attendanceRecords": [
            /// 🔹 NOV 2025
            {"date": "2025-11-08", "status": "P"},
            {"date": "2025-11-09", "status": "P"},
            {"date": "2025-11-10", "status": "P"},
            {"date": "2025-11-24", "status": "A"},
            {"date": "2025-11-26", "status": "L"},

            /// 🔹 DEC 2025
            {"date": "2025-12-01", "status": "P"},
            {"date": "2025-12-02", "status": "P"},
            {"date": "2025-12-03", "status": "A"},
            {"date": "2025-12-04", "status": "P"},
            {"date": "2025-12-05", "status": "L"},
            {"date": "2025-12-06", "status": "P"},
            {"date": "2025-12-07", "status": "P"},
            {"date": "2025-12-08", "status": "A"},
            {"date": "2025-12-11", "status": "L"},
            {"date": "2025-12-15", "status": "P"},
          ],
        },
      ],
    },
  };

  Map<DateTime, String> mapAttendanceByDate(List records) {
    final Map<DateTime, String> map = {};

    for (var r in records) {
      final d = DateTime.parse(r['date']);
      map[DateTime(d.year, d.month, d.day)] = r['status'];
    }
    return map;
  }

  Map<String, int> calculateMonthSummary(
    Map<DateTime, String> attendance,
    DateTime month,
  ) {
    int p = 0, a = 0, l = 0;

    attendance.forEach((date, status) {
      if (date.year == month.year && date.month == month.month) {
        if (status == 'P') p++;
        if (status == 'A') a++;
        if (status == 'L') l++;
      }
    });

    return {"present": p, "absent": a, "leave": l, "total": p + a + l};
  }

  DateTime getMinMonth(List records) {
    final dates = records.map((e) => DateTime.parse(e['date'])).toList()
      ..sort();
    return DateTime(dates.first.year, dates.first.month);
  }

  DateTime getMaxMonth(List records) {
    final dates = records.map((e) => DateTime.parse(e['date'])).toList()
      ..sort();
    return DateTime(dates.last.year, dates.last.month);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocBuilder<GetStudentCubit, GetStudentsStates>(
      builder: (context, state) {
        if (state is GetStudentSuccessState) {
          final selectedIndex = state.selectedIndex;
          final selectedChild =
              studentAttendanceApi['data']['children'][selectedIndex];

          final records = selectedChild['attendanceRecords'];

          final attendanceMap = mapAttendanceByDate(records);

          final currentMonth = selectedMonth ?? getMaxMonth(records);

          final monthSummary = calculateMonthSummary(
            attendanceMap,
            currentMonth,
          );

          final student = state.students[selectedIndex];
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              centerTitle: true,
              title: CustomText(
                text: 'Attendance',
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              actions: [
                InkWell(
                  onTap: () {
                    openWardBottomSheet(
                      context, state.students,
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
                        backgroundImage: NetworkImage(student.photo??''),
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
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SafeArea(
                  child: Column(
                    children: [
                      Container(
                        width: size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: AppColors.borderColor),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 15.0,
                            horizontal: 20,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,

                            children: [
                              // Spacer(),
                              Column(
                                children: [
                                  InfoItem(
                                    context: context,
                                    title: 'Student Name',
                                    value: '${student.firstName} ${student.lastName}',
                                  ),
                                ],
                              ),
                              Spacer(),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  InfoItem(
                                    context: context,
                                    title: 'Class',
                                    value: '${student.className}-${student.sectionName}',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: size.height * 0.015),
                      SchoolEventCalendar(
                        isAttenDance: true,
                        events: attendanceMap.entries.map((e) {
                          return {
                            "eventDate":
                                "${e.key.year}-${e.key.month.toString().padLeft(2, '0')}-${e.key.day.toString().padLeft(2, '0')}",
                            "status": e.value,
                          };
                        }).toList(),
                        currentMonth: currentMonth,
                        onMonthChanged: (month) {
                          setState(() {
                            selectedMonth = month;
                          });
                        },
                      ),

                      const SizedBox(height: 16),
                      if (monthSummary['present'] == 0 &&
                          monthSummary['absent'] == 0 &&
                          monthSummary['leave'] == 0)
                        SizedBox(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/images/calender_illu.png',
                                height: 220,
                              ),
                              CustomText(
                                text: 'No Data Available',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      if (monthSummary['present'] != 0 &&
                          monthSummary['absent'] != 0 &&
                          monthSummary['leave'] != 0)
                        AttendanceSummaryCard(summary: monthSummary),
                      const SizedBox(height: 25),

                      AttendancePieChart(
                        present: monthSummary['present']!,
                        absent: monthSummary['absent']!,
                        leave: monthSummary['leave']!,
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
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
