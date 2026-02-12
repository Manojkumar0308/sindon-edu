import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/admission/bloc/class_section_cubit.dart';
import 'package:sindon_edu_app/admission/bloc/class_section_states.dart';
import 'package:sindon_edu_app/admission/bloc/student_assign_cubit.dart';
import 'package:sindon_edu_app/admission/bloc/student_assign_state.dart';
import 'package:sindon_edu_app/admission/bloc/student_search_state.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../utils/colors.dart';
import '../../utils/helper_methods.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';
import '../../widgets/customTextField.dart';
import '../../widgets/custom_buttons.dart';
import '../../widgets/selection_box.dart';
import '../bloc/student_search_cubit.dart';
import '../models/student_search_model.dart';

class AdmissionForm extends StatefulWidget {
  const AdmissionForm({super.key});

  @override
  State<AdmissionForm> createState() => _AdmissionFormState();
}

class _AdmissionFormState extends State<AdmissionForm> {
  // Form Key
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Text Editing Controllers
  final TextEditingController _admsnNoController = TextEditingController();

  final TextEditingController _dobController = TextEditingController();

  final TextEditingController _classController = TextEditingController();


  void _resetAdmissionForm() {
    FocusScope.of(context).unfocus();
    _admsnNoController.clear();
    _dobController.clear();

    selectedClassId = null;
    selectedSectionId = null;

    selectedClassName = 'Select Class';
    selectedSectionName = 'Select Section';

    studentSearchModel = null;
    matchedStudent = null;

  }


  Map<String, dynamic>? matchedStudent;
  bool isSearched = false;
  String selectedClass = '';
  String getFormattedClass(String selectedClass, String selectedSection) {
    if (selectedClass.startsWith('Class')) {
      final classNumber = selectedClass.replaceAll('Class', '').trim();
      return "$classNumber$selectedSection"; // 9C
    }
    return "$selectedClass$selectedSection";
  }





  int? selectedClassId;
  String selectedClassName = 'Select Class';

  List<Map<String, dynamic>> classes = [];
  String selectedSection = 'Select Section';
  int? selectedSectionId;
  String selectedSectionName = 'Select Section';

  List<Map<String, dynamic>> sectionList = [];

  bool get isSectionEnabled => selectedClassId != null;

  @override
  void initState() {
    context.read<ClassCubit>().getClass(context: context);
    super.initState();
  }

  StudentSearchModel? studentSearchModel;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocConsumer<StudentSearchCubit, StudentSearchState>(
      builder: (context, state) {
        final bool isLoading = state is StudentSearchLoadingState;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: CustomText(
              text: 'Add Your Ward',
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(14.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Student Name
                  CustomText(
                    text: 'Student Admission No. *',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 8),
                  CustomFormTextField(
                    controller: _admsnNoController,
                    hintText: 'Enter Admission No.',
                    prefixIcon: Icon(LucideIcons.user, size: 18),
                    validator: (value) =>
                        validateRequired(value, 'Enter Admission No.'),
                  ),
                  const SizedBox(height: 20),

                  CustomText(
                    text: 'Date of Birth *',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: () => selectDate(context, _dobController),
                    child: AbsorbPointer(
                      child: CustomFormTextField(
                        controller: _dobController,
                        hintText: 'DD/MM/YYYY',
                        prefixIcon: Icon(LucideIcons.calendar, size: 18),
                        readOnly: true,
                        validator: (value) =>
                            validateRequired(value, 'Date of birth'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: 'Class *',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 6),

                            /// CLASS
                            BlocBuilder<ClassCubit, SchoolClassesState>(
                              builder: (context, state) {
                                if (state is SchoolClassesSuccessState) {
                                  classes = state.schoolClassesModel.data!
                                      .map((e) => {'id': e.id, 'name': e.name})
                                      .toList();
                                }

                                return InkWell(
                                  onTap: () {
                                    openSelectionDialog(
                                      context: context,
                                      title: 'Select Class',
                                      items: classes,
                                      selectedId: selectedClassId,
                                      onSelected: (id, name) {
                                        setState(() {
                                          selectedClassId = id; // ✅ ID stored
                                          selectedClassName =
                                              name; // ✅ Name shown
                                        });
                                        context
                                            .read<SectionCubit>()
                                            .getSections(
                                              context: context,
                                              classId: id,
                                            );
                                      },
                                    );
                                  },
                                  child: SelectionBox(
                                    value: selectedClassName,
                                    color: selectedClassName == 'Select Class'
                                        ? Colors.grey
                                        : null,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              text: 'Section *',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            const SizedBox(height: 6),

                            /// SECTION
                            BlocBuilder<SectionCubit, SchoolSectionsState>(
                              builder: (context, state) {
                                if (state is SchoolSectionsSuccessState) {
                                  sectionList = state.schoolSectionModel.data!
                                      .map((e) => {'id': e.id, 'name': e.name})
                                      .toList();
                                }
                                return InkWell(
                                  onTap:
                                      isSectionEnabled && sectionList.isNotEmpty
                                      ? () {
                                          openSelectionDialog(
                                            context: context,
                                            title: 'Select Section',
                                            items: sectionList,
                                            selectedId: selectedSectionId,
                                            onSelected: (id, name) {
                                              setState(() {
                                                selectedSectionId = id;
                                                selectedSectionName = name;
                                              });
                                            },
                                          );
                                        }
                                      : null,
                                  child: SelectionBox(
                                    value: selectedSectionName,
                                    color:
                                        selectedSectionName == 'Select Section'
                                        ? Colors.grey
                                        : null,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 40),
                  SizedBox(width: double.infinity, child: _buildResultUI()),
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 15.0,
                right: 15.0,
                bottom: 5,
              ),
              child: CustomButton(
                width: size.width,
                borderRadius: 5,
                color: AppColors.shineBlue,
                onTap: () {
                  final dob = formatApiDob(_dobController.text.trim());


                  if (_formKey.currentState!.validate()) {
                    context.read<StudentSearchCubit>().studentSearch(
                      context: context,
                      admNo: _admsnNoController.text.trim().toUpperCase(),
                      dob: formatApiDob(_dobController.text) ?? 'N/A',
                      classId: selectedClassId ?? 0,
                      sectionId: selectedSectionId ?? 0,
                    );
                  }
                },
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      isLoading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : CustomText(
                              text: 'Find Your Ward',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: 1.2,
                            ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      listener: (BuildContext context, StudentSearchState state) {
        if (state is StudentSearchSuccessState) {
          final result = state.studentSearchModel;
          studentSearchModel = state.studentSearchModel;
          Fluttertoast.showToast(
            msg: result.message ?? 'Your matched found successfully',
          );

        }

        if (state is StudentSearchErrorState) {
          final err = state.err;
          studentSearchModel = StudentSearchModel(
            status: false,
            message: state.err.toString(),
            data: [],
          );
          Fluttertoast.showToast(msg: err.toString());
        }
      },
    );
  }

  @override
  void dispose() {
    // Dispose all controllers
    _admsnNoController.dispose();

    _dobController.dispose();

    _classController.dispose();

    super.dispose();
  }

  Widget _studentDetailCard(StudentData student) {
    return BlocConsumer<StudentAssignCubit,StudentAssignState>(
      listener:(context,state){

        if(state is StudentAssignSuccessState){
          final result = state.studentAssignModel;

          FocusScope.of(context).unfocus();
          Fluttertoast.showToast(
            msg: result.message ?? 'Your Ward Added Successfully',
          );
_resetAdmissionForm();
          context.read<StudentSearchCubit>().resetSearch();
          context.go(RoutesName.dashboard);

        }
        if(state is StudentAssignErrorState){
       final err =   state.err;


       Fluttertoast.showToast(msg: err.toString());

        }



      },
      builder: (context,state) {
        final bool isLoading = state is StudentAssignLoadingState;
        if(state is StudentAssignErrorState){


          return _errorUI(state.err.toString());
        }

        if(state is StudentAssignLoadingState){

          return Center(child: CircularProgressIndicator(color: AppColors.shineBlue,),);

        }
        return Column(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.borderColor),
                          ),
                          child: ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: student.photo.toString(),
                              placeholder: (context, url) => Skeletonizer(
                                enabled: true,
                                enableSwitchAnimation: true,
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(shape: BoxShape.circle),
                                ),
                              ),
                              errorWidget: (context, url, error) =>
                                  const Icon(Icons.person),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                text: '${student.firstName} ${student.lastName}',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                              const SizedBox(height: 4),
                              CustomText(
                                text:
                                    'Class: ${student.studentClass}-${student.section} | Roll: ${student.rollNo}',
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.grey.shade100,
                      ),
                      child: IntrinsicHeight(
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: 'Adm No.',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    const SizedBox(height: 2),
                                    CustomText(
                                      text: student.admissionNo ?? '',
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 10),
                              // 🔹 Vertical Line
                              const VerticalDivider(
                                thickness: 1,
                                width: 24,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CustomText(
                                      text: 'DOB',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    const SizedBox(height: 2),
                                    CustomText(
                                      text: formatDateToReadable(student.dob),
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Material(
                color: Colors.white,
                elevation: 2,
                borderRadius: BorderRadius.circular(8),
                shadowColor: Colors.black12,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    if (studentSearchModel?.status == true &&
                        studentSearchModel!.data != null &&
                        studentSearchModel!.data!.isNotEmpty) {
                      _openProceedDialog(studentSearchModel!.data!.first);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderColor),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: CustomText(
                      text: 'ADD YOUR WARD',
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: AppColors.shineBlue,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      }
    );
  }

  Widget? _buildResultUI() {
    if (studentSearchModel == null) {
      return _searchPlaceholder();
    }

    if (studentSearchModel!.status == true &&
        studentSearchModel!.data != null &&
        studentSearchModel!.data!.isNotEmpty) {
      return _studentDetailCard(studentSearchModel!.data!.first);
    }

    return _errorUI(studentSearchModel!.message ?? 'No student found');
  }

  Widget _searchPlaceholder() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/search_ward.png', height: 180),
        const SizedBox(height: 12),
        CustomText(
          text: 'Search Your Ward',
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ],
    );
  }

  Widget _errorUI(String message) {
    final size = MediaQuery.of(context).size;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/no_search.png', height: size.height * 0.25),
        const SizedBox(height: 10),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search, color: Colors.grey),
            SizedBox(width: 5),
            CustomText(
              text: message,
              fontSize: 16,
              fontWeight: FontWeight.w600,

              textAlign: TextAlign.center,
            ),
          ],
        ),
      ],
    );
  }

  void _openProceedDialog(StudentData student) {

    showConfirmDialog(
      context,
      CustomText(
        text: 'Are you sure you want to add this ward to your account?',
        fontSize: 15,
        textAlign: TextAlign.center,
        fontWeight: FontWeight.w600,
      ),
        (){


          context.read<StudentAssignCubit>().studentAssign(context: context, stusesId: student.studentSessionId.toString());

        }
    );
  }
}
