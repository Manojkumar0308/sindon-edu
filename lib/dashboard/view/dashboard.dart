import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/utils/router/router_name/router_name.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../utils/colors.dart';
import '../../utils/helper_methods.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/student_avatar.dart';
import '../../widgets/student_detail_card.dart';
import '../bloc/get_student_cubit.dart';
import '../bloc/get_students_states.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen>
    with TickerProviderStateMixin {
  int selectedIndex = 0;
  late AnimationController _wardController;
  late AnimationController _menuController;
  late Animation<double> _wardAnimation;
  bool _isLoading = true;
  @override
  void initState() {
    super.initState();
    context.read<GetStudentCubit>().fetchStudent(context: context);
    _wardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _menuController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _wardAnimation = CurvedAnimation(
      parent: _wardController,
      curve: Curves.easeOut,
    );

    _wardController.forward();
    _menuController.forward();
  }

  @override
  void dispose() {
    _wardController.dispose();
    _menuController.dispose();
    super.dispose();
  }

  List<Widget> menuItems = [
    MenuCard(
      text: 'Home Work',
      count: '5',
      image: 'assets/images/homework.png',
      height: 65,
      width: 65,
    ),
    MenuCard(
      text: 'Notifications',
      count: '5',
      image: 'assets/images/bell_image.png',
      height: 65,
      width: 65,
    ),
    MenuCard(
      text: 'Update/Circulars',
      count: '7',
      image: 'assets/images/circulars.png',
      // height: 65,
      // width: 65,
    ),
    MenuCard(
      text: 'Live Class',
      count: '7',
      image: 'assets/images/live_class.png',
      height: 60,
      width: 60,
    ),
    MenuCard(
      text: 'Attendance',
      count: '7',
      image: 'assets/images/attendance.png',
      height: 65,
      width: 65,
    ),
    MenuCard(
      text: 'Refer Our School',
      count: '7',
      image: 'assets/images/refer.png',
      height: 65,
      width: 65,
    ),
    MenuCard(
      text: 'Syllabus',
      count: '7',
      image: 'assets/images/syllabus.png',
      height: 65,
      width: 65,
    ),
    MenuCard(
      text: 'Fee Reminder',
      count: '7',
      image: 'assets/images/fee_reminder_menu.png',
      height: 65,
      width: 55,
    ),

    MenuCard(
      text: 'Transactions',
      count: '2',
      image: 'assets/images/transaction.png',
      // height: 30,
      // width: 30,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _dashboardBody(context);
  }

  Widget _dashboardBody(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(LucideIcons.textAlignCenter, color: Colors.black),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        centerTitle: true,
        title: CustomText(
          text: 'Dashboard',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.bell, color: Colors.black),
            onPressed: () {
              context.push(RoutesName.notifications);
            },
          ),
        ],
      ),
      drawer: buildAppDrawer(context),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<GetStudentCubit>().fetchStudent(context: context);
          },
          child: SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: BlocBuilder<GetStudentCubit, GetStudentsStates>(
                builder: (context, state) {
                  if ((state is GetStudentSuccessState &&
                          state.students.isNotEmpty) ||
                      state is GetStudentLoadingState) {
                    final students = state is GetStudentSuccessState
                        ? state.students
                        : [];

                    final selectedIndex = state is GetStudentSuccessState
                        ? state.selectedIndex
                        : 0;

                    final student = students.isNotEmpty
                        ? students[selectedIndex]
                        : null;
                    // final students = state.students;
                    // final selectedIndex = state.selectedIndex;
                    // final student = students[selectedIndex];
                    return Skeletonizer(
                      enabled: state is GetStudentLoadingState,
                      enableSwitchAnimation: state is GetStudentLoadingState,
                      child: Column(
                        children: [
                          Container(
                            width: size.width,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const CustomText(
                                    text: 'Your Wards',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),

                                  const SizedBox(height: 10),
                                  Wrap(
                                    alignment: WrapAlignment.start,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.start,
                                    runAlignment: WrapAlignment.start,
                                    runSpacing: 5,
                                    spacing: 2,

                                    children: [
                                      ...List.generate(students.length, (
                                        index,
                                      ) {
                                        final s = students[index];

                                        return AnimatedBuilder(
                                          animation: _wardAnimation,
                                          builder: (context, child) {
                                            final delay = index * 0.15;
                                            final value =
                                                (_wardAnimation.value - delay)
                                                    .clamp(0.0, 1.0);

                                            return Opacity(
                                              opacity: value,
                                              child: Transform.scale(
                                                scale: 0.8 + (0.2 * value),
                                                child: child,
                                              ),
                                            );
                                          },
                                          child: GestureDetector(
                                            onTap: () {
                                              context
                                                  .read<GetStudentCubit>()
                                                  .selectStudent(index);
                                            },
                                            child: StudentAvatar(
                                              imageUrl: s.photo ?? '',
                                              name:
                                                  '${s.firstName} ${s.lastName}',
                                              isSelected:
                                                  selectedIndex == index,
                                            ),
                                          ),
                                        );
                                      }),
                                      const SizedBox(width: 10),

                                      Column(
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              context.push(
                                                RoutesName.admsnForm,
                                              );
                                            },
                                            child: Skeleton.leaf(
                                              child: Container(
                                                width: 50,
                                                height: 50,
                                                margin: const EdgeInsets.all(6),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                    color: Colors.grey.shade400,
                                                  ),
                                                ),
                                                child: const Icon(Icons.add),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          const CustomText(
                                            text: 'Add Ward',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),
                          if (student != null)
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 400),
                              child: StudentDetailCard(
                                key: ValueKey(student.admissionNo),
                                student: student,
                              ),
                            ),

                          const SizedBox(height: 15),

                          Column(
                            children: List.generate(menuItems.length, (index) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: AnimatedMenuItem(
                                  index: index,
                                  totalItems: menuItems.length,
                                  controller: _menuController,
                                  child: menuItems[index],
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    );
                  }
                  if (state is GetStudentSuccessState &&
                      state.students.isEmpty) {
                    return SizedBox(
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
                    );
                  }
                  if (state is GetStudentErrorState) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.7,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/no_search.png',
                            height: size.height * 0.28,
                            width: size.width * 0.6,
                          ),
                          const SizedBox(height: 10),
                          CustomText(
                            text: state.err,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(Icons.refresh, color: AppColors.shineBlue),
                              SizedBox(width: 4),
                              TextButton(
                                onPressed: () {
                                  if (state.err.contains('token expired')) {
                                    context.pushReplacement(RoutesName.login);
                                  }
                                  context.read<GetStudentCubit>().fetchStudent(
                                    context: context,
                                  );
                                },
                                child: CustomText(
                                  text: 'Retry',
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.shineBlue,
                                ),
                              ),
                            ],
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
        ),
      ),
    );
  }
}
