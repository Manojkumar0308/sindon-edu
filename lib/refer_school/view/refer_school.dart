import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/widgets/customTextField.dart';
import 'package:sindon_edu_app/widgets/custom_buttons.dart';

import '../../utils/bloc/gender_cubit.dart';
import '../../utils/colors.dart';
import '../../utils/helper_methods.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';
import '../../widgets/gender_widget.dart';

 enum Gender { Male, Female, Other }
class ReferSchool extends StatefulWidget {
  const ReferSchool({super.key});

  @override
  State<ReferSchool> createState() => _ReferSchoolState();
}

class _ReferSchoolState extends State<ReferSchool> {
TextEditingController nameController = TextEditingController();

TextEditingController fatherController = TextEditingController();

TextEditingController fatherMobileController = TextEditingController();

TextEditingController dobController = TextEditingController();

TextEditingController addressController = TextEditingController();

TextEditingController appliedClassController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        centerTitle: true,
        elevation: 0,
        title: CustomText(
          text: 'Refer School',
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
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                SizedBox(height: 10,),
                CustomText(text: 'Child Name*',fontSize: 16,fontWeight: FontWeight.w600,),
                SizedBox(height: 8,),
                CustomFormTextField(controller: nameController,hintText: 'Enter Child Name',
                  prefixIcon: Icon(LucideIcons.user, size: 18),validator: (value) =>
                      validateRequired(value, 'Child Name')),
                SizedBox(height: 15,),
                CustomText(text: 'Father Name*',fontSize: 16,fontWeight: FontWeight.w600,),
                SizedBox(height: 8,),
                CustomFormTextField(controller: fatherController,hintText: 'Enter Father Name',
                  prefixIcon: Icon(LucideIcons.user, size: 18),validator: (value) =>
                        validateRequired(value, 'Father Name')),
                SizedBox(height: 15,),
                CustomText(text: 'Father Mobile Number*',fontSize: 16,fontWeight: FontWeight.w600,),
                SizedBox(height: 8,),
                CustomFormTextField(controller: fatherMobileController,hintText: 'Enter Father Mobile Number',
                    prefixIcon: Icon(Icons.phone_android, size: 18), validator: (value) =>
                      validateRequired(value, 'Father Mobile Number'),),
                SizedBox(height: 15,),
                CustomText(text: 'Child DOB*',fontSize: 16,fontWeight: FontWeight.w600,),
                SizedBox(height: 8,),
                GestureDetector(
                  onTap: () => selectDate(context,dobController),
                  child: AbsorbPointer(
                    child: CustomFormTextField(
                      controller: dobController,
                      hintText: 'DD/MM/YYYY',
                      prefixIcon: Icon(LucideIcons.calendar, size: 18),
                      readOnly: true,
                      validator: (value) =>
                          validateRequired(value, 'Child DOB'),
                    ),
                  ),
                ),
                SizedBox(height: 15,),
                CustomText(text: 'Child Gender*',fontSize: 16,fontWeight: FontWeight.w600,),
                SizedBox(height: 8,),
                BlocBuilder<GenderCubit, Gender?>(
                  builder: (context, selectedGender) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Expanded(
                          child: GenderOption(
                            label: 'Male',
                            gender: Gender.Male,
                            isSelected: selectedGender == Gender.Male,
                            onTap: () {
                              context.read<GenderCubit>().selectGender(Gender.Male);
                            },
                          ),
                        ),
SizedBox(width: size.width*0.02,),

                        Expanded(
                          child: GenderOption(
                            label: 'Female',
                            gender: Gender.Female,
                            isSelected: selectedGender == Gender.Female,
                            onTap: () {
                              context.read<GenderCubit>().selectGender(Gender.Female);
                            },
                          ),
                        ),

                        SizedBox(width: size.width*0.02,),
                        Expanded(
                          child: GenderOption(
                            label: 'Other',
                            gender: Gender.Other,
                            isSelected: selectedGender == Gender.Other,
                            onTap: () {
                              context.read<GenderCubit>().selectGender(Gender.Other);
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SizedBox(height: 15,),
                CustomText(text: 'Applied Class*',fontSize: 16,fontWeight: FontWeight.w600,),
                SizedBox(height: 8,),
                CustomFormTextField(
                  controller: appliedClassController,
                  hintText: 'e.g., 1, 2, 3',
                  prefixIcon: Icon(LucideIcons.graduationCap, size: 18),
                  validator: (value) => validateRequired(value, 'Applied Class'),
                ),
                SizedBox(height: 15,),
                CustomText(text: 'Address*',fontSize: 16,fontWeight: FontWeight.w600,),
                SizedBox(height: 8,),
                CustomFormTextField(controller: addressController, hintText: 'Enter Address', prefixIcon: Icon(CupertinoIcons.map_pin, size: 18),
                    validator: (value) => validateRequired(value, 'Address'),),   SizedBox(height: 15,),

              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(child: Padding(
        padding: const EdgeInsets.only(left: 15.0, right: 15.0, bottom: 5),
        child: CustomButton(
            width: size.width,
            borderRadius: 5,
            color: AppColors.shineBlue,
            child:  CustomText(
          text:'Submit',
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white,
          letterSpacing: 1.2,
        ),
        onTap:(){
          showConfirmDialog(context,CustomText(
            text:
            'Are you sure to submit this form for further process?',
            fontSize: 15,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w600,

            // color: Colors.grey.shade700,
          ),
              (){}
          );
        }
        ),
      ))
      ,
    );
  }
}


