import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/live_classes/bloc/live_class_cubit.dart';
import 'package:sindon_edu_app/live_classes/bloc/live_classes_states.dart';
import 'package:sindon_edu_app/utils/image_string.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../dashboard/bloc/get_student_cubit.dart';
import '../dashboard/bloc/get_students_states.dart';
import '../utils/colors.dart';
import '../utils/helper_methods.dart';
import '../widgets/customText.dart';
import '../widgets/empty_widget.dart';
import '../widgets/info_item.dart';
import 'live_class_widget.dart';

class LiveClasses extends StatelessWidget {
  const LiveClasses({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<GetStudentCubit, GetStudentsStates>(
      builder: (context, state) {
        if (state is GetStudentSuccessState) {
          final student = state.students[state.selectedIndex];
          context.read<LiveClassCubit>().fetchLiveClass(
            classId: student.classId,
            sectionId: student.sectionId,
            context: context,
          );
          return RefreshIndicator(
            onRefresh: () async {
              context.read<LiveClassCubit>().fetchLiveClass(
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
                  text: 'Live Class',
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
              body: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                      value:
                                          '${student.firstName} ${student.lastName}',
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
                                      value:
                                          '${student.className}-${student.sectionName}',
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: size.height * 0.015),
                        Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: SizedBox(
                            height: 200,
                            width: size.width,
                            child: Image.asset(
                              'assets/images/live_class.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        CustomText(
                          text: 'Live Classes',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: 15),
                        BlocBuilder<LiveClassCubit, LiveClassStates>(
                          builder: (context, state) {
                            if (state is LiveClassLoadingState) {
                              return ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: 5,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 15),
                                itemBuilder: (_, index) {
                                  return Skeletonizer(
                                    enabled: true,
                                    enableSwitchAnimation: true,
                                    child: LiveClassWidget(liveClasses: null),
                                  );
                                },
                              );
                            }
                            if (state is LiveClassErrorState) {
                              final err = state.err;
                              return SizedBox(
                                height: size.height * 0.3,
                                child: EmptyWidget(
                                  size: size,
                                  student: student,
                                  text: err,
                                  image: AppImages.error,
                                  onTap: () {
                                    context
                                        .read<LiveClassCubit>()
                                        .fetchLiveClass(
                                          classId: student.classId,
                                          sectionId: student.sectionId,
                                          context: context,
                                        );
                                  },
                                ),
                              );
                            }

                            if (state is LiveClassSuccessState) {
                              final liveClass = state.liveClasses;
                              if (state.liveClasses.isEmpty) {
                                return EmptyWidget(
                                  size: size,
                                  student: student,
                                  text: 'No live classes available',
                                  onTap: () {
                                    context
                                        .read<LiveClassCubit>()
                                        .fetchLiveClass(
                                          classId: student.classId,
                                          sectionId: student.sectionId,
                                          context: context,
                                        );
                                  },
                                  image: AppImages.noData,
                                );
                              }

                              return ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: liveClass.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 15),
                                itemBuilder: (_, index) {
                                  final data = liveClass[index];
                                  return LiveClassWidget(liveClasses: data);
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
