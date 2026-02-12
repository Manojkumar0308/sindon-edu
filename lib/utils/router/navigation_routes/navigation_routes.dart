import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sindon_edu_app/about_us/view/about_us.dart';
import 'package:sindon_edu_app/admission/view/admission_form.dart';
import 'package:sindon_edu_app/attendance/view/attendance.dart';
import 'package:sindon_edu_app/auth/view/auth_screen.dart';
import 'package:sindon_edu_app/auth/view/login_screen.dart';
import 'package:sindon_edu_app/auth/view/otp_screen.dart';
import 'package:sindon_edu_app/camera/camera_view.dart';
import 'package:sindon_edu_app/circulars/view/circular_detail.dart';
import 'package:sindon_edu_app/circulars/view/circulars.dart';
import 'package:sindon_edu_app/dashboard/view/dashboard.dart';
import 'package:sindon_edu_app/fee_reminder/view/fee_detail.dart';
import 'package:sindon_edu_app/fee_reminder/view/fee_reminder.dart';
import 'package:sindon_edu_app/gallery/view/gallery.dart';
import 'package:sindon_edu_app/home/view/home_screen.dart';
import 'package:sindon_edu_app/homework/view/homework.dart';
import 'package:sindon_edu_app/live_classes/live_classes.dart';
import 'package:sindon_edu_app/notifications/view/notifications.dart';
import 'package:sindon_edu_app/payment_history/model/payment_fee_model.dart';
import 'package:sindon_edu_app/payment_history/view/payment_detail.dart';
import 'package:sindon_edu_app/payment_history/view/payment_history.dart';
import 'package:sindon_edu_app/profile/view/editProfile_screen.dart';
import 'package:sindon_edu_app/profile/view/profile_view.dart';
import 'package:sindon_edu_app/refer_school/view/refer_school.dart';
import 'package:sindon_edu_app/scholarship_test/view/scholarship_form.dart';
import 'package:sindon_edu_app/scholarship_test/view/scholarship_test.dart';
import 'package:sindon_edu_app/support_page/view/support_page.dart';
import 'package:sindon_edu_app/syllabus/view/syllabus.dart';
import 'package:sindon_edu_app/syllabus/view/syllabus_detail.dart';
import 'package:sindon_edu_app/transactions/view/transaction_history.dart';
import 'package:sindon_edu_app/utils/router/router_name/router_name.dart';

import '../../../dashboard/model/get_student_model.dart';
import '../../../dashboard/model/student_model.dart';
import '../../../gallery/view/gallery_grid.dart';
import '../../../gallery/view/image_preview.dart';
import '../../../homework/model/homework_model.dart';
import '../../../homework/view/homework_detail.dart';
import '../../../splash/view/splash_screen.dart';

class AppRoutes {
  static final routes = <GoRoute>[
    GoRoute(
      path: '/',
      name: 'splash',
      builder: (context, state) => SplashScreen(),
    ),

    GoRoute(
      path: RoutesName.home,
      name: RoutesName.home,
      pageBuilder: (context, state) {
        // final chatData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: HomePage());
      },
    ),
    GoRoute(
      path: RoutesName.auth,
      name: RoutesName.auth,
      pageBuilder: (context, state) {
        // final chatData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: AuthScreen());
      },
    ),
    GoRoute(
      path: RoutesName.login,
      name: RoutesName.login,
      pageBuilder: (context, state) {
        // final chatData = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(child: LoginScreen());
      },
    ),
    GoRoute(
      path: RoutesName.otp,
      name: RoutesName.otp,
      pageBuilder: (context, state) {
        final number = state.extra;

        return _slideRightToLeft(
          child: OtpAuthenticationScreen(data: number.toString()),
        );
      },
    ),
    GoRoute(
      path: RoutesName.admsnForm,
      name: RoutesName.admsnForm,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: AdmissionForm());
      },
    ),
    GoRoute(
      path: RoutesName.dashboard,
      name: RoutesName.dashboard,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: DashBoardScreen());
      },
    ),
    GoRoute(
      path: RoutesName.notifications,
      name: RoutesName.notifications,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;

        return _slideRightToLeft(
          child: NotificationsScreen(isFromNoti: extra?['isFromNoti'] == true),
        );
      },
    ),
    GoRoute(
      path: RoutesName.feeReminder,
      name: RoutesName.feeReminder,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: FeeReminder());
      },
    ),
    GoRoute(
      path: RoutesName.circulars,
      name: RoutesName.circulars,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: CircularsScreen());
      },
    ),
    GoRoute(
      path: RoutesName.attendance,
      name: RoutesName.attendance,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: AttendanceScreen());
      },
    ),
    GoRoute(
      path: RoutesName.syllabus,
      name: RoutesName.syllabus,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: SyllabusScreen());
      },
    ),
    GoRoute(
      path: RoutesName.aboutUs,
      name: RoutesName.aboutUs,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: AboutUsScreen());
      },
    ),
    GoRoute(
      path: RoutesName.gallery,
      name: RoutesName.gallery,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: GalleryView());
      },
    ),
    GoRoute(
      path: RoutesName.profile,
      name: RoutesName.profile,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: ProfileView());
      },
    ),

    GoRoute(
      path: RoutesName.editProfile,
      name: RoutesName.editProfile,
      pageBuilder: (context, state) {
        final student = state.extra as GetStudentData;

        return _slideRightToLeft(
          child: EditProfileScreen(studentData: student),
        );
      },
    ),
    GoRoute(
      path: RoutesName.scholarshipView,
      name: RoutesName.scholarshipView,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: ScholarshipTestView());
      },
    ),
    GoRoute(
      path: RoutesName.scholarshipForm,
      name: RoutesName.scholarshipForm,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: ScholarshipForm());
      },
    ),
    GoRoute(
      path: RoutesName.homeWorkView,
      name: RoutesName.homeWorkView,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: HomeWorkView());
      },
    ),
    GoRoute(
      path: RoutesName.homeWorkDetail,
      name: RoutesName.homeWorkDetail,
      pageBuilder: (context, state) {
        final args = state.extra as Map<String, dynamic>;

        final homework = args['homework'] as Homework;
        final subjects = args['subjects'] as List<Subject>;
        return _slideRightToLeft(
          child: HomeworkDetail(homework: homework, homeworkList: subjects),
        );
      },
    ),
    GoRoute(
      path: RoutesName.referSchool,
      name: RoutesName.referSchool,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: ReferSchool());
      },
    ),
    GoRoute(
      path: RoutesName.liveClass,
      name: RoutesName.liveClass,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: LiveClasses());
      },
    ),
    GoRoute(
      path: RoutesName.feeDetail,
      name: RoutesName.feeDetail,
      pageBuilder: (context, state) {
        final feeData = state.extra as PendingFeeList;
        return _slideRightToLeft(child: FeeDetail(feeData: feeData));
      },
    ),
    GoRoute(
      path: RoutesName.paymentHistory,
      name: RoutesName.paymentHistory,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: PaymentHistoryView());
      },
    ),
    GoRoute(
      path: RoutesName.transactionHistory,
      name: RoutesName.transactionHistory,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: TransactionHistory());
      },
    ),
    GoRoute(
      path: RoutesName.support,
      name: RoutesName.support,
      pageBuilder: (context, state) {
        return _slideRightToLeft(child: SupportPage());
      },
    ),
    GoRoute(
      path: RoutesName.paymentDetail,
      name: RoutesName.paymentDetail,
      pageBuilder: (context, state) {
        final args = state.extra as Map<String, dynamic>;

        final InvoiceHistory invoice = args['invoice'];
        final List<FeeHead> feeHeads = args['feeHeads'];
        final FeesModel feesModel = args['feeModel'];

        return _slideRightToLeft(
          child: PaymentDetail(
            invoice: invoice,
            feeHeads: feeHeads,
            feesModel: feesModel,
          ),
        );
      },
    ),
    GoRoute(
      path: RoutesName.circularDetail,
      name: RoutesName.circularDetail,
      pageBuilder: (context, state) {
        final circularDetail = state.extra as Map<String, dynamic>?;
        return _slideRightToLeft(
          child: CircularDetail(circularData: circularDetail ?? {}),
        );
      },
    ),
    GoRoute(
      path: RoutesName.cameraView,
      name: RoutesName.cameraView,
      pageBuilder: (context, state) {
        final cameras = state.extra as List<CameraDescription>? ?? [];

        return _slideRightToLeft(child: CameraScreen(cameras: cameras));
      },
    ),
    GoRoute(
      path: RoutesName.syllabusDetail,
      name: RoutesName.syllabusDetail,
      pageBuilder: (context, state) {
        final syllabusDetail = state.extra as Map<String, dynamic>?;
        return _slideRightToLeft(
          child: SyllabusDetail(subject: syllabusDetail ?? {}),
        );
      },
    ),
    GoRoute(
      path: RoutesName.imagepreView,
      name: RoutesName.imagepreView,
      pageBuilder: (context, state) {
        final data = state.extra as Map<String, dynamic>;
        return _slideRightToLeft(
          child: ImagePreviewScreen(
            images: data['images'],
            initialIndex: data['index'],
          ),
        );
      },
    ),
    GoRoute(
      path: RoutesName.galleryGridView,
      name: RoutesName.galleryGridView,
      pageBuilder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        final title = extra['title'] as String? ?? '';
        final images = extra['images'] as List<String>? ?? [];

        final folder = GalleryFolder(title: title, images: images);

        return _slideRightToLeft(child: GalleryGridView(folder: folder));
      },
    ),
  ];

  static CustomTransitionPage _slideRightToLeft({required Widget child}) {
    return CustomTransitionPage(
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: Curves.easeOutCubic));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }
}
