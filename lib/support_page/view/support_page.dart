import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/support_page/bloc/support_cubit.dart';
import 'package:sindon_edu_app/support_page/bloc/support_states.dart';
import 'package:sindon_edu_app/widgets/empty_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../utils/colors.dart';

import '../../utils/image_string.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  final String phoneNumber = '+91822822055';
  final String whatsappNumber = '+91822822055';
  final String email = 'support@school.com';

  // URL Launcher Methods
  // void _launchPhone() async {
  //   final uri = Uri.parse('tel:$phoneNumber');
  //   if (!await launchUrl(uri)) {
  //     debugPrint('Could not launch $uri');
  //   }
  // }

  void _launchPhone(String number) async {
    final uri = Uri.parse('tel:$number');
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $uri');
    }
  }

  void _launchWhatsApp(String number) async {
    final uri = Uri.parse('https://wa.me/$number');
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $uri');
    }
  }

  //
  // void _launchWhatsApp() async {
  //   final uri = Uri.parse(
  //     'https://wa.me/${whatsappNumber.replaceAll('+', '')}',
  //   );
  //   if (!await launchUrl(uri)) {
  //     debugPrint('Could not launch $uri');
  //   }
  // }

  // void _launchEmail() async {
  //   final uri = Uri(
  //     scheme: 'mailto',
  //     path: email,
  //     query: 'subject=Support%20Request&body=Hello%20School,',
  //   );
  //   if (!await launchUrl(uri)) {
  //     debugPrint('Could not launch $uri');
  //   }
  // }
  void _launchEmail(String email) async {
    final uri = Uri(
      scheme: 'mailto',
      path: email,
      query: '',
    );
    if (!await launchUrl(uri)) {
      debugPrint('Could not launch $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size =  MediaQuery.of(context).size;
    return RefreshIndicator(
      onRefresh: ()async { await context.read<SupportCubit>().getSupport(context: context);
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          title: CustomText(
            text: 'Support',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 15.0),
              child: InkWell(
                onTap: () {
                  context.push(RoutesName.notifications);
                },
                child: Icon(LucideIcons.bell, color: Colors.black87),
              ),
            ),
          ],
        ),
        body: BlocBuilder<SupportCubit,SupportStates>(
          builder: (context,state) {

            if(state is SupportInitialState){
              context.read<SupportCubit>().getSupport(context: context);
            }
            if(state is SupportLoadingState){
              return Skeletonizer(
                  enableSwitchAnimation: true,enabled: true,justifyMultiLineText: true,
                  child: _supportSkeleton());
            }
            if (state is SupportErrorState) {
              return SizedBox(
                height: MediaQuery.of(context).size.height*0.7,
                child: Center(
                  child: EmptyWidget(size: size,  student: null,
                    text: state.err,
                    image: AppImages.error,
                    onTap: () {
                      final cubit = context.read<SupportCubit>();
                      cubit.getSupport(context: context);
                    },),
                ),
              );
            }
      if(state is SupportSuccessState) {
        final data = state.supportModel.data;
        return SingleChildScrollView(
      physics: AlwaysScrollableScrollPhysics(),
      child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    CustomText(
                      text: 'Need Help? Contact us via any of the following ways:',
                      fontSize: 14,
                      color: Colors.grey.shade700,
                    ),
                    const SizedBox(height: 20),
                    _contactCard(
                      icon: LucideIcons.phoneCall,
                      title: 'Call Us',
                      color: Colors.green,
                      child:
                      Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ListView.separated(
                          itemCount: data?.mobiles?.length??0,
                          shrinkWrap: true,physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (_,index){

                            return InkWell(
                              onTap: () => _launchPhone(data?.mobiles?[index]??''),

                              child: Container(
                                child: Row(
                                  children: [
                                    Icon(LucideIcons.phone,size: 13,color: Colors.grey,),SizedBox(width: 8,),
                                    CustomText(text: data?.mobiles?[index]??'',fontSize: 13,color: Colors.green,fontWeight: FontWeight.w600,),
                                  ],
                                ),
                              ),);
                          }, separatorBuilder: (BuildContext context, int index) { return SizedBox(height: 5,); },),
                      )
                    ),
                    const SizedBox(height: 12),
                    _contactCard(
                      icon: LucideIcons.messageCircle,
                      title: 'WhatsApp',
                      color: Colors.teal,
                      child:
                      _pipeClickableRow(
                        items: [data?.whatsappNumber ?? ''],
                        onTap: _launchWhatsApp,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _contactCard(
                      icon: LucideIcons.mail,
                      title: 'Email',
                      color: Colors.blue,
                      child: Padding(
                        padding: const EdgeInsets.only(top:2.0),
                        child: ListView.separated(
                          itemCount: data?.emails?.length??0,
                          shrinkWrap: true,physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (_,index){

                          return InkWell(
                            onTap: () => _launchEmail(data?.emails?[index]??''),

                            child: Container(
                              child: Row(
                                children: [
                                  Icon(LucideIcons.mail,size: 13,color: Colors.grey,),SizedBox(width: 8,),
                                  CustomText(text: data?.emails?[index]??'',fontSize: 13,color: AppColors.shineBlue,fontWeight: FontWeight.w600,),
                                ],
                              ),
                            ),);
                        }, separatorBuilder: (BuildContext context, int index) { return SizedBox(height: 5,); },),
                      )

                    ),
                  ],
                ),
              ),
        );
      }
      return SizedBox.shrink();
          }
        ),
      ),
    );
  }

  Widget _contactCard({
    required IconData? icon,
    required String? title,
    required Color? color,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      decoration: BoxDecoration(
        color: color?.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color!.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: title??'N/A',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                const SizedBox(height: 4),
                child,
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _pipeClickableRow({
    required List<String> items,
    required void Function(String value) onTap,
    required Color color,
  }) {
    return Wrap(
      children: List.generate(items.length, (index) {
        return InkWell(
          onTap: () => onTap(items[index]),
          child: Padding(
            padding: const EdgeInsets.only(right: 4),
            child: CustomText(
            text:  index == items.length - 1
                  ? items[index]
                  : '${items[index]}  | ',
            fontSize: 13,color: color,fontWeight: FontWeight.w600,
            ),
          ),
        );
      }),
    );
  }
  Widget _supportSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: List.generate(3, (index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 12, width: 120),
                      const SizedBox(height: 8),
                      Container(height: 10, width: double.infinity),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

}
