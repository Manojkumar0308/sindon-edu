import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/homework/model/homework_model.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/widgets/empty_widget.dart';
import 'package:sindon_edu_app/widgets/info_item.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../dashboard/bloc/get_student_cubit.dart';
import '../../dashboard/bloc/get_students_states.dart';
import '../../utils/colors.dart';
import '../../utils/image_string.dart';
import '../../widgets/customText.dart';
import '../bloc/homework_cubit.dart';
import '../bloc/homework_states.dart';

class HomeWorkView extends StatelessWidget {
  const HomeWorkView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocBuilder<GetStudentCubit, GetStudentsStates>(
      builder: (context, state) {
        if (state is GetStudentSuccessState) {
          final student = state.students[state.selectedIndex];
          context.read<HomeworkCubit>().fetchHomework(
            classId: student.classId,
            sectionId: student.sectionId,
            context: context,
          );

          return RefreshIndicator(
            onRefresh: () async {
              context.read<HomeworkCubit>().fetchHomework(
                classId: student.classId,
                sectionId: student.sectionId,
                context: context,
              );
            },
            child: Scaffold(
              backgroundColor: AppColors.white,
              appBar: AppBar(
                backgroundColor: Colors.white,
                centerTitle: true,
                title: CustomText(
                  text: 'HomeWork',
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
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
                          child: Container(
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
                                        value:
                                            '${student.firstName} ${student.lastName}',
                                      ),
                                    ],
                                  ),
                                  Spacer(),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      InfoItem(
                                        context: context,
                                        title: 'Class',
                                        value:
                                            '${student.className}-${student.sectionName}',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        BlocBuilder<HomeworkCubit, HomeworkStates>(
                          builder: (context, hwState) {
                            if (hwState is HomeworkLoadingState) {
                              return Skeletonizer(
                                enabled: true,
                                enableSwitchAnimation: true,
                                child: ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: 10,
                                  itemBuilder: (_, __) => const HomeWorkCard(
                                    homework: null,
                                    subject: null,
                                  ),
                                ),
                              );
                            }
                            if (hwState is HomeworkErrorState) {
                              return SizedBox(
                                height: size.height * 0.7,
                                child: EmptyWidget(
                                  size: size,
                                  student: student,
                                  text: hwState.message,
                                  image: AppImages.noData,
                                  onTap: () {
                                    context.read<HomeworkCubit>().fetchHomework(
                                      classId: student.classId,
                                      sectionId: student.sectionId,
                                      context: context,
                                    );
                                  },
                                ),
                              );
                            }
                            if (hwState is HomeworkSuccessState) {
                              /// EMPTY LIST
                              if (hwState.homeworks.isEmpty) {
                                return SizedBox(
                                  height: size.height * 0.7,
                                  child: Center(
                                    child: EmptyWidget(
                                      size: size,
                                      student: student,
                                      text: 'No homework available',
                                      image: AppImages.noData,
                                      onTap: () {
                                        context
                                            .read<HomeworkCubit>()
                                            .fetchHomework(
                                              classId: student.classId,
                                              sectionId: student.sectionId,
                                              context: context,
                                            );
                                      },
                                    ),
                                  ),
                                );
                              }
                              return ListView.builder(
                                physics: NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemCount:
                                    hwState.homeworks.first.subjects?.length,
                                itemBuilder: (_, index) {
                                  final homework =
                                      hwState.homeworks.first.subjects?[index];
                                  final homeWorkdetail =
                                      hwState.homeworks.first;

                                  return InkWell(
                                    onTap: () {
                                      context.push(
                                        '/homework_detail',
                                        extra: {
                                          'homework': homeWorkdetail,
                                          'subjects':
                                              homeWorkdetail.subjects ?? [],
                                        },
                                      );
                                    },
                                    child: HomeWorkCard(
                                      homework: homeWorkdetail,
                                      subject: homework,
                                    ),
                                  );
                                },
                              );
                            }
                            return SizedBox.shrink();
                          },
                        ),
                      ],
                    ),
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

class HomeWorkCard extends StatelessWidget {
  final Homework? homework;
  final Subject? subject;
  const HomeWorkCard({super.key, this.homework, required this.subject});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              // border: Border.all(color: AppColors.borderColor),
            ),
            child: CachedNetworkImage(
              imageUrl: '',
              fit: BoxFit.cover,
              errorWidget: (context, url, error) =>
                  Image.asset('assets/images/book.png', fit: BoxFit.cover),
              placeholder: (_, __) => Skeletonizer(
                child: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    // border: Border.all(color: AppColors.borderColor),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: size.width * 0.025),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomText(
                          text: homework?.homeworkDate ?? 'N/A',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 10),
                      CustomText(
                        text: 'Homework',
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        child: CustomText(
                          text: 'Sent By - ${homework?.postedBy}',
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    SizedBox(width: size.width * 0.03),

                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.borderColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.keyboard_arrow_right, size: 20),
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
