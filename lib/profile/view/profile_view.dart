import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/homework/bloc/homework_cubit.dart';
import 'package:sindon_edu_app/utils/router/router_name/router_name.dart';

import '../../dashboard/bloc/get_student_cubit.dart';
import '../../dashboard/bloc/get_students_states.dart';
import '../../homework/bloc/homework_states.dart';
import '../../utils/colors.dart';
import '../../utils/helper_methods.dart';
import '../../widgets/customText.dart';

import 'editProfile_screen.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  int selectedChildIndex = 0;
  final Map<String, dynamic> studentProfileApi = {
    "status": true,
    "message": "Student profile details fetched successfully",
    "data": {
      "parentId": 1001,
      "parentName": "Mr. Rajesh Sharma",
      "contact": "+91 9876543210",

      "children": [
        {
          "studentId": 501,
          "admissionNo": "ADM2023-501",
          "studentName": "Aarav Sharma",
          "class": "9C",

          "rollNo": "23",
          "session": "2025-26",
          "gender": "Male",
          "dob": "2010-03-15",

          "fatherName": "Rajesh Sharma",
          "motherName": "Sunita Sharma",

          "contact": "+91 9876543210",
          "address": "Flat No. 12, Green Park Society, Jaipur, Rajasthan",

          "profilePicUrl": "https://randomuser.me/api/portraits/men/32.jpg",
        },

        {
          "studentId": 502,
          "admissionNo": "ADM2021-502",
          "studentName": "Anaya Sharma",
          "class": "7A",

          "rollNo": "11",
          "session": "2025-26",
          "gender": "Female",
          "dob": "2012-08-22",

          "fatherName": "Rajesh Sharma",
          "motherName": "Sunita Sharma",

          "contact": "+91 9876543210",
          "address": "Flat No. 12, Green Park Society, Jaipur, Rajasthan",

          "profilePicUrl": "https://randomuser.me/api/portraits/women/44.jpg",
        },

        {
          "studentId": 503,
          "admissionNo": "ADM2019-503",
          "studentName": "Vivaan Sharma",
          "class": "5B",

          "rollNo": "7",
          "session": "2025-26",
          "gender": "Male",
          "dob": "2014-01-10",

          "fatherName": "Rajesh Sharma",
          "motherName": "Sunita Sharma",

          "contact": "+91 9876543210",
          "address": "Flat No. 12, Green Park Society, Jaipur, Rajasthan",

          "profilePicUrl": "https://randomuser.me/api/portraits/men/12.jpg",
        },
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<GetStudentCubit, GetStudentsStates>(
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
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              centerTitle: true,
              title: CustomText(
                text: 'Student Profile',
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 15.0),
                  child: InkWell(
                    splashColor: Colors.blue.withOpacity(0.1),radius: 35,
                    customBorder: CircleBorder(),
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
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white,
                      child:
                      ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: student.photo ?? '',
                          width: 38,
                          height: 38,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: Colors.grey.shade300,
                            child: const Center(
                              child: SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            // color: Colors.grey.shade200,
                            child:  Icon(
                              CupertinoIcons.person_alt_circle,
                              size: 40,color: Colors.grey.shade300,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      profileCard(
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                height: 60,
                                width: 60,
                                imageUrl: student.photo ?? '',
                                fit: BoxFit.cover,
                                errorWidget: (context, url, error) =>
                                    const Icon(CupertinoIcons.person_alt_circle,size: 50,),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text:
                                        '${student.firstName} ${student.lastName}',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  CustomText(
                                    text:
                                        'Class ${student.className}-${student.sectionName} | Roll No ${student.rollNo}',
                                    fontSize: 13,
                                    color: Colors.grey,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15),
                            IconButton(
                              icon: const Icon(LucideIcons.filePen, size: 20),
                              onPressed: () {
                                context.push(
                                  RoutesName.editProfile,
                                  extra: student,
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 15),
                      CustomText(
                        text: 'Personal Details',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 15),

                      profileCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            infoRow(
                              'Admission No',
                              student.admissionNo ?? 'N/A',
                            ),
                            infoRow(
                              "Father's Name",
                              student.fatherName ?? 'N/A',
                            ),
                            infoRow(
                              "Mother's Name",
                              student.motherName ?? 'N/A',
                            ),
                            infoRow('DOB', formatDateToReadable(student.dob)),
                            infoRow('Gender', 'N/A'),
                            infoRow(
                              'Session',
                              studentProfileApi['data']['children'][selectedChildIndex]['session'],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 15),
                      CustomText(
                        text: 'Address details',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 15),

                      profileCard(
                        child: CustomText(
                          text: 'N/A',
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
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

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: CustomText(
              text: label,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          Expanded(
            flex: 3,
            child: CustomText(text: value, fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget profileCard({required Widget child}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}
