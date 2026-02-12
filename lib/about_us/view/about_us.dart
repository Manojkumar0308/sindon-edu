import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sindon_edu_app/utils/api_endpoints.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import 'package:sindon_edu_app/widgets/empty_widget.dart';

import '../../helper_methods/reusable_methods.dart';
import '../../utils/colors.dart';
import '../../utils/image_string.dart';
import '../bloc/about_us_cubit.dart';
import '../bloc/about_us_state.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: CustomText(
            text: 'About Us',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          bottom: TabBar(
            // isScrollable: true,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColors.shineBlue,
            indicatorWeight: 3,
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),

            tabs: [
            Tab(text: 'About Us'),
            Tab(text: 'Privacy Policy'),
            Tab(text: 'Terms & Conditions'),
          ],),
        ),
        
        body:
        SafeArea(
          child: const TabBarView(
            children: [
              AboutTab(),
              PrivacyPolicyTab(),
              TermsConditionsTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class AboutTab extends StatelessWidget {
  const AboutTab({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<AboutUsCubit, AboutUsState>(
      builder: (context,state) {
        if(state is AboutUsInitialState){
          context.read<AboutUsCubit>().getAboutUs(context: context, pageType:ApiEndpoints.about);

        }
        if(state is AboutUsErrorState){
          return SizedBox(height: size.height*0.7,child: Center(child: EmptyWidget(size: size, student: null, text: state.err, image: AppImages.error,onTap: (){
            context.read<AboutUsCubit>().getAboutUs(context: context, pageType:ApiEndpoints.about);
          },)),);
        }
        if(state is AboutUsSuccessState) {
          final list = state.contentResponseModel.data;

          if (list == null || list.isEmpty) {
            return SizedBox(height: size.height*0.7,child: Center(child: EmptyWidget(size: size, student: null, text: 'No content found', image: AppImages.noData)),);
          }
          return SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: list.map((e) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: CustomText(
                      text: e.content ?? '',
                      fontSize: 14,
                      lineHeight: 1.6,
                    ),
                  );
                }).toList(),),
            )
          );
        }
        return SizedBox.shrink();
      }
    );
  }
}


class PrivacyPolicyTab extends StatelessWidget {
  const PrivacyPolicyTab({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<AboutUsCubit, AboutUsState>(
      builder: (context,state) {
        if(state is AboutUsInitialState){
          context.read<AboutUsCubit>().getAboutUs(context: context, pageType:ApiEndpoints.privacyPolicy);

        }
        if(state is AboutUsErrorState){
          return SizedBox(height: size.height*0.7,child: Center(child: EmptyWidget(size: size, student: null, text: state.err, image: AppImages.error,onTap: (){ context.read<AboutUsCubit>().getAboutUs(context: context, pageType:ApiEndpoints.privacyPolicy);},)),);
        }
        if(state is AboutUsSuccessState) {
          final list = state.contentResponseModel.data;

          if (list == null || list.isEmpty) {
            return SizedBox(height: size.height*0.7,child: Center(child: EmptyWidget(size: size, student: null, text: 'No content found', image: AppImages.noData)),);
          }
          return SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: list.map((e) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: CustomText(
                    text: e.content ?? '',
                    fontSize: 14,
                    lineHeight: 1.6,
                  ),
                );
              }).toList(),),
          )
        );
        }
        return SizedBox.shrink();
      }
    );
  }
}


class TermsConditionsTab extends StatelessWidget {
  const TermsConditionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<AboutUsCubit, AboutUsState>(
      builder: (context,state) {
        if(state is AboutUsInitialState){
          context.read<AboutUsCubit>().getAboutUs(context: context, pageType:ApiEndpoints.termsCondition);

        }
        if(state is AboutUsErrorState){
          return SizedBox(height: size.height*0.7,child: Center(child: EmptyWidget(size: size, student: null, text: state.err, image: AppImages.error,onTap: (){
            context.read<AboutUsCubit>().getAboutUs(context: context, pageType:ApiEndpoints.termsCondition);
          },)),);
        }
        if(state is AboutUsSuccessState) {
          final list = state.contentResponseModel.data;

          if (list == null || list.isEmpty) {
            return SizedBox(height: size.height*0.7,child: Center(child: EmptyWidget(size: size, student: null, text: 'No content found', image: AppImages.noData)),);
          }
          return SingleChildScrollView(
            physics: AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: list.map((e) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: CustomText(
                    text: e.content ?? '',
                    fontSize: 14,
                    lineHeight: 1.6,
                  ),
                );
              }).toList(),),
          )
        );
        }
        return SizedBox.shrink();
      }
    );
  }
}

