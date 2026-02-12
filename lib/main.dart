import 'dart:convert';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'package:sindon_edu_app/auth/bloc/resendOtpCubit.dart';
import 'package:sindon_edu_app/homework/bloc/homework_cubit.dart';
import 'package:sindon_edu_app/payment_history/bloc/payment_fee_cubit.dart';
import 'package:sindon_edu_app/utils/bloc/error_cubit.dart';
import 'package:sindon_edu_app/utils/bloc/gender_cubit.dart';
import 'package:sindon_edu_app/utils/global_variable.dart';
import 'package:sindon_edu_app/utils/navigator_key_class.dart';

import 'about_us/bloc/about_us_cubit.dart';
import 'admission/bloc/add_ward_cubit.dart';
import 'admission/bloc/class_section_cubit.dart';
import 'admission/bloc/student_assign_cubit.dart';
import 'admission/bloc/student_search_cubit.dart';
import 'auth/bloc/auto_login_cubit.dart';
import 'auth/bloc/logout_cubit.dart';
import 'auth/bloc/match_otp_cubit.dart';
import 'auth/bloc/send_otp_cubit.dart';
import 'dashboard/bloc/get_student_cubit.dart';
import 'gallery/bloc/gallery_cubit.dart';
import 'live_classes/bloc/live_class_cubit.dart';
import 'notifications/bloc/notification_cubit.dart';
import 'support_page/bloc/support_cubit.dart';
import 'utils/bloc/profile_pic bloc.dart';
import 'utils/router/app_router/app_router.dart';
import 'utils/router/router_name/router_name.dart';
import 'widgets/error_widget_class.dart';

late final List<CameraDescription> cameras;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await setupFlutterNotifications();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  cameras = await availableCameras();
  FirebaseMessaging.onMessage.listen(showFlutterNotification);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await FirebaseMessaging.instance.requestPermission();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProfilePicCubit()),
        BlocProvider(create: (_) => GenderCubit()),
        BlocProvider(create: (_) => HomeworkCubit()),
        BlocProvider(create: (_) => ErrorCubit()),
        BlocProvider(create: (_) => SendOtpCubit()),
        BlocProvider(create: (_) => MatchOtpCubit()),
        BlocProvider(create: (_) => AutoLoginCubit()),
        BlocProvider(create: (_) => ResendOtpCubit()),
        BlocProvider(create: (_) => ClassCubit()),
        BlocProvider(create: (_) => SectionCubit()),
        BlocProvider(create: (_) => AutoLoginCubit()),
        BlocProvider(create: (_) => LogoutCubit()),
        BlocProvider(create: (_) => StudentSearchCubit()),
        BlocProvider(create: (_) => AddWardCubit()),
        BlocProvider(
          create: (context) =>
              GetStudentCubit()..fetchStudent(context: context),
        ),
        BlocProvider(create: (_) => StudentAssignCubit()),
        BlocProvider(create: (_) => LiveClassCubit()),
        BlocProvider(create: (_) => PaymentFeeCubit()),
        BlocProvider(create: (_) => NotificationCubit()),
        BlocProvider(create: (context) => SupportCubit()),
        BlocProvider(create: (context) => AboutUsCubit()),
        BlocProvider(create: (context) => GalleryCubit()..getGallery(context: context)),
      ],

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) {
        print('TERMINATED notification tapped');
        print(message.data);

        Future.delayed(const Duration(milliseconds: 500), () {
          handleNotificationNavigation(message.data);
        });
      }
    });
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📩 FOREGROUND NOTIFICATION RECEIVED');
      print(message.toMap());
      print(message.notification?.toMap());
      debugPrint('➡️ messageId: ${message.messageId}');
      debugPrint('➡️ from: ${message.from}');
      debugPrint('➡️ data: ${message.data}');
      debugPrint('➡️ notification: ${message.notification}');
      debugPrint('➡️ title: ${message.notification?.title}');
      debugPrint('➡️ body: ${message.notification?.body}');

      showFlutterNotification(message);
    });

    // Background state
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('BACKGROUND notification tapped');
      print(message.data);

      handleNotificationNavigation(message.data);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Sindon Edu App',
      routerConfig: AppRouter.router,

      debugShowCheckedModeBanner: false,
      builder: (BuildContext context, Widget? widget) {
        ErrorWidget.builder = (FlutterErrorDetails details) {
          return ErrorWidgetClass(details);
        };
        return widget ?? SizedBox();
      },
      theme: ThemeData(
        textTheme: GoogleFonts.latoTextTheme(),
        useMaterial3: false,
        appBarTheme: AppBarTheme(
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
        ),
      ),
    );
  }
}

Future<void> setupFlutterNotifications() async {
  const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

  final iosSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  final settings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );

  await flutterLocalNotificationsPlugin.initialize(
    settings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      if (response.payload == null) return;
      print('Manoj notification $response');

      if (response.payload == null) return;

      final Map<String, dynamic> data = jsonDecode(response.payload!);

      handleNotificationNavigation(data);
    },
  );

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('message recieved ${message}');
  await Firebase.initializeApp();
  await setupFlutterNotifications();
  await showFlutterNotification(message);
}

Future<void> showFlutterNotification(RemoteMessage message) async {
  String title =
      message.data['title'] ?? message.notification?.title ?? 'Notification';

  String body =
      message.data['body'] ?? message.notification?.body ?? 'New Notification';

  // Get image from multiple possible keys or use default
  String image =
      message.data['image'] ??
      message.data['image_url'] ??
      message.data['picture'] ??
      message.data['icon'] ??
      ''; // Empty if no image

  print('🔍 Final Title: $title, Body: $body');
  print('🖼️ Image from data: $image');

  // If no image in data, check notification
  if (image.isEmpty) {
    image =
        message.notification?.android?.imageUrl ??
        message.notification?.apple?.imageUrl ??
        '';
  }

  // If still no image, use your app's default logo
  if (image.isEmpty) {
    // Use your app's default image from assets or network
    image = 'https://yourdomain.com/app_logo.png'; // Replace with your logo URL
    print('⚠️ No image in notification, using default');
  }

  // Check if body is URL (for special cases)
  final bool bodyStartsWithUrl =
      body.trim().toLowerCase().startsWith('http://') ||
      body.trim().toLowerCase().startsWith('https://');

  if (bodyStartsWithUrl) {
    body = 'image';
    print(' Body starts with URL, replaced with "image"');
  }

  const String channelId = 'sindon_edu_channel';
  const String channelName = 'Notifications';

  // Create notification channel with high importance
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    channelId,
    channelName,
    description: 'Sindon App Notifications',
    importance: Importance.high,

    playSound: true,
    sound: RawResourceAndroidNotificationSound('notification'),
    enableVibration: true,
    enableLights: true,
    ledColor: Colors.blue,
    showBadge: true,
  );

  // Create or update channel
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.createNotificationChannel(channel);

  String? imagePath;

  // Always try to download image (even if it's default)
  if (image.isNotEmpty) {
    try {
      imagePath = await _downloadImage(image);
      print('Notification image downloaded: $imagePath');
    } catch (e) {
      print('Error downloading notification image: $e');
      // If download fails, don't use image
      imagePath = null;
    }
  }

  AndroidNotificationDetails androidDetails;

  if (imagePath != null) {
    // With image - use BigPictureStyle
    androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      enableLights: true,
      color: Colors.blue,
      largeIcon: FilePathAndroidBitmap(imagePath),
      styleInformation: BigPictureStyleInformation(
        FilePathAndroidBitmap(imagePath),
        largeIcon: FilePathAndroidBitmap(imagePath),
        contentTitle: title,
        summaryText: body,
        htmlFormatContentTitle: true,
        htmlFormatSummaryText: true,
      ),
      icon: '@mipmap/ic_launcher',
      showWhen: true,
      autoCancel: true,
    );
  } else {
    // Without image - use BigTextStyle
    androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      enableLights: true,
      color: Colors.blue,
      styleInformation: BigTextStyleInformation(
        body,
        contentTitle: title,
        htmlFormatContentTitle: true,
        htmlFormatBigText: true,
      ),
      icon: '@mipmap/ic_launcher',
      showWhen: true,
      autoCancel: true,
    );
  }

  final iosDetails = DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentSound: true,
    attachments: imagePath != null
        ? [DarwinNotificationAttachment(imagePath)]
        : const [],
  );

  final notificationDetails = NotificationDetails(
    android: androidDetails,
    iOS: iosDetails,
  );

  print('📱 Showing notification - Title: $title, Body: $body');

  try {
    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      notificationDetails,
      payload: jsonEncode(message.data),
    );
    print('✅ Notification displayed successfully');
  } catch (e) {
    print('❌ Error displaying notification: $e');
  }
}

Future<String?> _downloadImage(String url) async {
  try {
    print('Downloading notification image from: $url');
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final directory = await getTemporaryDirectory();
      final filename =
          'notification_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final filePath = '${directory.path}/$filename';

      final File imageFile = File(filePath);
      await imageFile.writeAsBytes(response.bodyBytes);

      print('✅ Image downloaded successfully: $filePath');
      return filePath;
    } else {
      print('❌ Failed to download image. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('❌ Error downloading image: $e');
  }
  return null;
}

void handleNotificationNavigation(Map<String, dynamic> data) {
  final context = GlobalVariables.globalNavigatorKey.currentContext;
  if (context == null) {
    debugPrint('❌ Context null, navigation skipped');
    return;
  }

  final type = data['app_type'];

  debugPrint('➡️ Navigating for type: $type');

  Future.delayed(const Duration(milliseconds: 300), () {
    switch (type) {
      case 'Parent':
        context.push(RoutesName.notifications, extra: {'isFromNoti': true});
        break;

      default:
        context.go(
          RoutesName.dashboard,
          // extra: {'isFromNotification': true}
        );
        break;
    }
  });
}
