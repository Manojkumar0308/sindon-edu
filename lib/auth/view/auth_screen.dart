import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/utils/app_strings.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';

import '../../utils/colors.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';
import '../../widgets/custom_buttons.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
      ),
      body: SizedBox(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  child: FadeIn(child: Image.asset('assets/images/signup.png')),
                ),
            
                FadeIn(
                  child: CustomText(
                    text: 'Welcome To',
                    fontSize: size.height*0.03,
                    fontWeight: FontWeight.w600,
                    // color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 20),
                Center(
                  child: FadeIn(
                    child: Container(
                      height: size.height * 0.12,
                      width: size.width * 0.65,
                      child: Image.asset(
                        'assets/images/sindon_logo.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: FadeIn(
                    child: CustomText(
                      text: AppStrings.authText,
                      fontSize: 16,
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w600,
                      // color: AppColors.textPrimary,
                      lineHeight: 1.5,
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  child: FadeIn(
                    child: CustomButton(
                      width: size.width,
                      borderRadius: 5,
                      color: AppColors.shineBlue,
                      // gradient: AppColors.blueShineGradient,
                      onTap: () {
                        context.push(RoutesName.login);
                      },
                      child: Center(
                        child: CustomText(
                          text: 'Log In',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
