import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/auth/bloc/send_otp_cubit.dart';
import 'package:sindon_edu_app/auth/bloc/send_otp_state.dart';
import 'package:sindon_edu_app/utils/router/router_name/router_name.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import 'package:sindon_edu_app/widgets/customTextField.dart';
import 'package:sindon_edu_app/widgets/custom_buttons.dart';
import '../../utils/bloc/error_cubit.dart';
import '../../utils/colors.dart';
import '../../widgets/animation_menu.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  TextEditingController mobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 15.0),
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'By continuing, you agree to our ',
                style: TextStyle(fontSize: 15, color: Colors.grey),
                textAlign: TextAlign.center,
              ),

              /// TERMS
              TextButton(
                onPressed: () {
                  // TODO: Navigate to Terms screen
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Terms',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.shineBlue,
                  ),
                ),
              ),

              const Text(
                ' & ',
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),

              /// PRIVACY POLICY
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Privacy Policy',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.shineBlue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Center(
                          child: SizedBox(
                            height: size.height * 0.28,
                            child: FadeIn(
                              child: Image.asset(
                                'assets/images/login.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: FadeIn(
                          child: CustomText(
                            text: "Manage Your Children's Education",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            lineHeight: 1.4,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      Center(
                        child: FadeIn(
                          child: CustomText(
                            text: "Welcome",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Center(
                        child: FadeIn(
                          child: CustomText(
                            text: "Enter your mobile number to continue",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: FadeIn(
                          child: CustomText(
                            text: "Mobile Number",
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                        child: FadeIn(
                          child: CustomTextField(
                            controller: mobController,
                            hintText: 'Enter 10 digit mobile number',
                            keyboardType: TextInputType.number,
                            prefix: CustomText(
                              text: '+91 | ',
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                            onChanged: (value) {
                              if (value.length == 10) {
                                FocusScope.of(context).unfocus();
                              }
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Padding(
                        padding: const EdgeInsets.all(15),
                        child: FadeIn(
                          child: BlocConsumer<SendOtpCubit, SendOtpStates>(
                            builder: (context, state) {
                              final bool isLoading =
                                  state is SendOtpLoadingState;
                              return CustomButton(
                                onTap: () {
                                  context.read<SendOtpCubit>().sendOtpApi(
                                    context: context,
                                    phoneNo: mobController.text,
                                  );
                                },
                                color: AppColors.shineBlue,
                                child: isLoading
                                    ? SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : CustomText(
                                        text: 'Send OTP',
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                              );
                            },
                            listener:
                                (BuildContext context, SendOtpStates state) {
                                  if (state is SendOtpSuccessState) {
                                    final response = state.sendOtpModel;
                                    Fluttertoast.showToast(
                                      msg:
                                          response.message ??
                                          "Otp sent successfully",
                                    );
                                    context
                                        .push(
                                          RoutesName.otp,
                                          extra: mobController.text,
                                        )
                                        .then((value) async {
                                          mobController.clear();
                                        });
                                  }
                                  if (state is SendOtpErrorState) {
                                    final err = state.err;

                                    Fluttertoast.showToast(msg: err);
                                  }
                                },
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
