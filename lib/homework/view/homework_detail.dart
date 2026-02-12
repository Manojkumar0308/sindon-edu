import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/widgets/custom_buttons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../utils/colors.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';
import '../../widgets/home_work_detail_widget.dart';
import '../model/homework_model.dart';

class HomeworkDetail extends StatelessWidget {
 const HomeworkDetail({super.key, required this.homeworkList, this.homework});
  final List<Subject> homeworkList;
 final Homework? homework;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        title: Column(
          children: [
            const CustomText(
              text: 'Today HomeWork',
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 2),
             CustomText(
              text: formatTextDate(homework?.homeworkDate),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ],
        ),
        centerTitle: true,

        actions: [
          IconButton(
            icon: const Icon(LucideIcons.bell, color: Colors.black),
            onPressed: () {
              context.push(RoutesName.notifications);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                Container(
                  width: size.width,
                  height: size.height * 0.25,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: CachedNetworkImage(imageUrl: homework?.image??'',placeholder: (_, __) => Skeletonizer(
                      enabled: true,enableSwitchAnimation: true,
                      child: Container(   width: size.width,
                        height: size.height * 0.25,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                        ),),
                    ),errorWidget: (context, url, error) =>  Image.asset(
                      'assets/images/homework.jpg',
                      fit: BoxFit.cover,
                    ),fit: BoxFit.cover,)


                  ),
                ),
                SizedBox(height: 5),
                CustomText(
                  text: 'Today Class Work',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Image.asset(
                          'assets/images/homework.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: size.width * 0.02),
                    Expanded(
                      child: CustomText(
                        text: 'Home Work | ${homeworkList.first.className??'-'}-${homeworkList.first.sectionName??'-'}',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: homeworkList.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 15),
                  itemBuilder: (_, index) {
                    final item = homeworkList[index];
                    return HomeWorkDetailWidget(
                      title: item.subjectName??'N/A',
                      desc: item.title??'N/A',
                    );
                  },
                ),
                SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: HomeWorkDetailWidget(
                        title: 'Audience',
                        desc:homework!.audience!.isEmpty || homework?.audience==null?'N/A':listToCommaString(homework?.audience) ,
                        icon: Icon(Icons.group, color: Colors.grey, size: 18),
                        descColor: Colors.grey,
                        titleColor: Colors.black,
                      ),
                    ),
                    SizedBox(width: 15,),
                    Expanded(
                      child: HomeWorkDetailWidget(
                        title: 'Published By',
                        desc: homework?.postedBy??'N/A',
                        descColor: Colors.grey,
                        titleColor: Colors.black,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 2),
          child: CustomButton(
            color: AppColors.shineBlue,
            borderRadius: 5,
            child: CustomText(
              text: 'Download',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ),
      ),
    );
  }
}
