import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/dashboard/model/student_model.dart';
import 'package:sindon_edu_app/utils/colors.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/widgets/custom_buttons.dart';

import '../../dashboard/model/get_student_model.dart';
import '../../widgets/customText.dart';
import '../../widgets/customTextField.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.studentData});
  final GetStudentData studentData;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController admissionCtrl;
  late TextEditingController nameCtrl;
  late TextEditingController classCtrl;
  late TextEditingController rollCtrl;
  late TextEditingController sectionCtrl;
  late TextEditingController dobCtrl;
  late TextEditingController genderCtrl;
  late TextEditingController contactCtrl;
  late TextEditingController fatherCtrl;
  late TextEditingController motherCtrl;
  late TextEditingController addressCtrl;

  @override
  void initState() {
    super.initState();
    admissionCtrl = TextEditingController(
      text: widget.studentData.admissionNo,
    );
    nameCtrl = TextEditingController(text: '${widget.studentData.firstName} ${widget.studentData.lastName}');
    classCtrl = TextEditingController(text: widget.studentData.className);
    rollCtrl = TextEditingController(text: widget.studentData.rollNo);
    sectionCtrl = TextEditingController(text: widget.studentData.sectionName);
    dobCtrl = TextEditingController(
      text: formatDateToReadable(widget.studentData.dob),
    );
    genderCtrl = TextEditingController(text: 'N/A');
    contactCtrl = TextEditingController(text: widget.studentData.mobile);
    fatherCtrl = TextEditingController(text: widget.studentData.fatherName);
    motherCtrl = TextEditingController(text: widget.studentData.motherName);

    addressCtrl = TextEditingController(text: 'N/A');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: CustomText(
          text: 'Edit Profile',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.grey.shade200, width: 1.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: widget.studentData.photo ?? '',
                        fit: BoxFit.contain,
                        errorWidget: (context, url, error) => Icon(
                          Icons.person,
                          size: 50,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              CustomText(
                text: 'Admission No',
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 8),
              CustomTextField(
                controller: admissionCtrl,
                hintText: 'Admission No',
                readOnly: true,
              ),
              const SizedBox(height: 12),
              CustomText(
                text: 'Name',
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 8),
              CustomTextField(
                prefixIcon: Icon(Icons.person, color: Colors.grey, size: 18),
                controller: nameCtrl,
                hintText: 'Student Name',
                readOnly: true,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Class',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: 8),
                        CustomTextField(
                          controller: classCtrl,
                          hintText: 'Class',
                          readOnly: true,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Roll',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: 8),
                        CustomTextField(
                          controller: rollCtrl,
                          hintText: 'Roll No',
                          readOnly: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              CustomText(
                text: 'DOB',
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 8),
              CustomTextField(
                prefixIcon: Icon(Icons.event, color: Colors.grey, size: 18),
                controller: dobCtrl,
                hintText: 'DOB',
                readOnly: true,
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        fieldHeading('Contact', isEditable: true),
                        SizedBox(height: 8),
                        CustomTextField(
                          prefixIcon: Icon(
                            Icons.phone_android,
                            color: Colors.grey,
                            size: 16,
                          ),
                          controller: contactCtrl,
                          hintText: 'Contact Number',
                          keyboardType: TextInputType.phone,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Gender',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: 8),
                        CustomTextField(
                          prefixIcon: Icon(
                            genderCtrl.text == "Female"
                                ? Icons.female_outlined
                                : genderCtrl.text == "Male"
                                ? Icons.male
                                : Icons.transgender,
                            color: Colors.grey,
                            size: 20,
                          ),
                          controller: genderCtrl,
                          hintText: 'Gender',
                          keyboardType: TextInputType.phone,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              CustomText(
                text: "Father's Name",
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 8),
              CustomTextField(
                prefixIcon: Icon(Icons.person, color: Colors.grey, size: 18),
                controller: fatherCtrl,
                hintText: 'Father Name',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              CustomText(
                text: "Mother's Name",
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: 8),
              CustomTextField(
                prefixIcon: Icon(Icons.person, color: Colors.grey, size: 18),
                controller: motherCtrl,
                hintText: 'Mother Name',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 12),
              fieldHeading('Address', isEditable: true),
              SizedBox(height: 8),
              CustomFormTextField(
                prefixIcon: Icon(
                  Icons.location_city,
                  color: Colors.grey,
                  size: 18,
                ),
                controller: addressCtrl,
                hintText: 'Address',
                maxLines: null,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 15.0, right: 15.0, bottom: 10),
          child: CustomButton(
            borderRadius: 5,
            color: AppColors.shineBlue,
            child: CustomText(
              text: 'Update',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget fieldHeading(String title, {bool isEditable = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        CustomText(text: title, fontSize: 14, fontWeight: FontWeight.w600),
        if (isEditable) ...[
          const SizedBox(width: 6),
          Icon(LucideIcons.filePen, size: 12),
        ],
      ],
    );
  }
}
