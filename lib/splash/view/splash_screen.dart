import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/auth/bloc/auto_login_state.dart';

import '../../auth/bloc/auto_login_cubit.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../utils/terminate_mode_navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _openedFromNotification = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 3), // Reduced from 3 to 2 seconds
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0.7,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();

    // Wait for first frame to be rendered before starting async operations
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await tapNotification();
      context.read<AutoLoginCubit>().autoLogin(
        context: context,
      ); // 👈 mandatory
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AutoLoginCubit, AutoLoginStates>(
      listener: (context, state) {
        if (_openedFromNotification) return;
        if (state is AutoLoginLoadingState) {}
        if (state is AutoLoginSuccessState) {
          if (!context.mounted) return;

          if (pendingNotificationData != null) {
            final data = pendingNotificationData!;
            pendingNotificationData = null;

            // 🔥 IMPORTANT: remove splash from stack
            context.push(RoutesName.notifications, extra: {'isFromNoti': true});

            return; // 🚫 STOP here
          }

          // 🚀 Normal flow
          context.go(RoutesName.dashboard);
        }
        if (state is AutoLoginErrorState) {
          Fluttertoast.showToast(msg: state.err);
          if (!context.mounted) return;
          context.pushReplacement(RoutesName.auth);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Transform.scale(scale: _animation.value, child: child);
            },
            child: Image.asset(
              "assets/images/sindon_logo.png",
              width: 200,
              height: 200,
            ),
          ),
        ),
      ),
    );
  }
}
