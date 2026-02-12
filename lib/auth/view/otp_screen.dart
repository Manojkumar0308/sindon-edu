import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/auth/bloc/match_otp_cubit.dart';
import 'package:sindon_edu_app/auth/bloc/send_otp_cubit.dart';
import 'package:sindon_edu_app/auth/bloc/send_otp_state.dart';
import 'package:sindon_edu_app/utils/router/router_name/router_name.dart';
import '../../utils/colors.dart';
import '../../widgets/animation_menu.dart';
import '../../widgets/customText.dart';
import '../../widgets/custom_buttons.dart';
import '../bloc/match_otp_state.dart';
import '../bloc/resendOtpCubit.dart';

class OtpAuthenticationScreen extends StatefulWidget {
  const OtpAuthenticationScreen({super.key, required this.data});
  final String data;

  @override
  State<OtpAuthenticationScreen> createState() =>
      _OtpAuthenticationScreenState();
}

class _OtpAuthenticationScreenState extends State<OtpAuthenticationScreen> {
  String get _otpValue {
    return _controllers.map((c) => c.text).join();
  }

  // Move controllers and focus nodes to parent widget
  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  late Timer _timer;
  int _secondsRemaining = 30;
  bool _canResend = false;
  bool _allFieldsFilled = false;

  @override
  void initState() {
    super.initState();
    _startTimer();

    _focusNodes.first.requestFocus();

    for (var controller in _controllers) {
      controller.addListener(_checkAllFieldsFilled);
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    for (var controller in _controllers) {
      controller.removeListener(_checkAllFieldsFilled);
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _secondsRemaining = 30;
    _canResend = false;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        if (mounted) {
          setState(() {
            _secondsRemaining--;
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _canResend = true;
          });
        }
        _timer.cancel();
      }
    });
  }

  void _resendOtp() {
    if (_canResend) {
      print("Resending OTP...");
      context.read<ResendOtpCubit>().resendOtpApi(
        context: context,
        phoneNo: widget.data,
      );
      clearOtp();
      _startTimer();
    }
  }

  void clearOtp() {
    for (var c in _controllers) {
      c.clear();
    }
    if (mounted) {
      setState(() {
        _allFieldsFilled = false;
      });
    }
    _focusNodes.first.requestFocus();
  }

  void _checkAllFieldsFilled() {
    bool allFilled = true;
    for (var controller in _controllers) {
      if (controller.text.isEmpty) {
        allFilled = false;
        break;
      }
    }

    if (allFilled != _allFieldsFilled && mounted) {
      setState(() {
        _allFieldsFilled = allFilled;
      });
    }
  }

  Widget _buildOtpBox(int index) {
    return SizedBox(
      width: 55,
      height: 55,
      child: TextField(
        cursorColor: Colors.black,
        cursorWidth: 1.2,
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          // color: AppColors.textPrimary,
        ),
        maxLength: 1,
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: Colors.grey.shade100,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade100, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade100, width: 0.5),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade100, width: 0.5),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 3) {
              _focusNodes[index + 1].requestFocus();
            } else {
              _focusNodes[index].unfocus();
            }
          } else {
            if (index > 0) {
              _focusNodes[index - 1].requestFocus();
            }
          }
          _checkAllFieldsFilled();
        },
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      // appBar: AppBar(backgroundColor: Colors.white, elevation: 0),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SafeArea(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    InkWell(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(Icons.arrow_back),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Center(
                  child: Container(
                    height: size.height * 0.28,

                    // width: size.width * 0.7,
                    child: FadeIn(
                      child: Image.asset(
                        'assets/images/otp.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                FadeIn(
                  child: CustomText(
                    text: 'OTP Authentication',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    // color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 15),
                FadeIn(
                  child: CustomText(
                    text:
                        'An authentication code has been sent\nto your phone number ${widget.data}',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    // color: AppColors.textSecondary,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 25),

                // OTP Fields directly here (not in separate widget)
                FadeIn(
                  child: Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(child: _buildOtpBox(0)),
                        const SizedBox(width: 10),
                        Flexible(child: _buildOtpBox(1)),
                        const SizedBox(width: 10),
                        Flexible(child: _buildOtpBox(2)),
                        const SizedBox(width: 10),
                        Flexible(child: _buildOtpBox(3)),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Timer and Resend Section
                FadeIn(
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CustomText(
                          text: 'Didn\'t receive code?  ',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        if (!_canResend)
                          Flexible(
                            child: CustomText(
                              text: 'Resend ( ${_secondsRemaining}s )',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        if (_canResend)
                          Flexible(
                            child: BlocConsumer<SendOtpCubit, SendOtpStates>(
                              builder: (context, state) {
                                final bool isLoading =
                                    state is SendOtpLoadingState;

                                return isLoading
                                    ? CupertinoActivityIndicator()
                                    : TextButton(
                                        onPressed: _resendOtp,
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          minimumSize: Size.zero,
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: CustomText(
                                          text: 'Resend OTP',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.shineBlue,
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
                                            'Otp Sent Successfully',
                                      );
                                    }
                                    if (state is SendOtpErrorState) {
                                      final err = state.err;
                                      Fluttertoast.showToast(msg: err);
                                    }
                                  },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                if (!_allFieldsFilled)
                  FadeIn(
                    child: SizedBox(
                      width: size.width * 0.7,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: AppColors.shineBlue,
                          side: BorderSide(
                            color: AppColors.shineBlue,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: CustomText(
                          text: 'Continue',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.shineBlue,
                        ),
                      ),
                    ),
                  ),

                if (_allFieldsFilled)
                  FadeIn(
                    child: BlocConsumer<MatchOtpCubit, MatchOtpStates>(
                      builder: (context, state) {
                        final bool isLoading = state is MatchOtpLoadingState;
                        return CustomButton(
                          width: size.width * 0.8,
                          borderRadius: 5,
                          color: AppColors.shineBlue,
                          onTap: () {
                            context.read<MatchOtpCubit>().matchOtpApi(
                              context: context,
                              phoneNo: '${widget.data}',
                              otp: _otpValue,
                            );
                          },
                          child: Center(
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
                                    text: 'Verify',
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                          ),
                        );
                      },
                      listener: (context, state) {
                        if (state is MatchOtpSuccessState) {
                          final response = state.matchOtpModel;
                          Fluttertoast.showToast(
                            msg: response.message ?? 'Some thing went wrong',
                          );
                          context.pushReplacement(RoutesName.dashboard);
                        }
                        if (state is MatchOtpErrorState) {
                          final err = state.err;
                          Fluttertoast.showToast(msg: err);
                        }
                      },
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
