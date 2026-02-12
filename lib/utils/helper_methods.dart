import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sindon_edu_app/admission/models/class_model.dart';
import 'package:sindon_edu_app/auth/bloc/logout_cubit.dart';
import 'package:sindon_edu_app/auth/bloc/logout_state.dart';
import 'package:sindon_edu_app/auth/bloc/match_otp_cubit.dart';
import 'package:sindon_edu_app/auth/bloc/send_otp_cubit.dart';
import 'package:sindon_edu_app/dashboard/model/get_student_model.dart';
import 'package:sindon_edu_app/helper_methods/reusable_methods.dart';

import '../admission/bloc/class_section_cubit.dart';
import '../camera/camera_view.dart';
import '../dashboard/bloc/get_student_cubit.dart';
import '../dashboard/model/student_model.dart';
import '../widgets/customText.dart';
import 'bloc/profile_pic bloc.dart';
import 'colors.dart';
import 'router/router_name/router_name.dart';

String maskNumber(String number) {
  if (number.length != 10) return number;

  String lastTwo = number.substring(8); // last 2 digits
  return '********$lastTwo';
}

Future<File?> pickFromGallery() async {
  final picker = ImagePicker();
  final picked = await picker.pickImage(source: ImageSource.gallery);

  if (picked != null) return File(picked.path);
  return null;
}

Future<File?> openCameraFlow(BuildContext context) async {
  try {
    // Get available cameras
    final cameras = await availableCameras();

    if (cameras.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No cameras available")));
      return null;
    }

    // Open CameraScreen via GoRouter and pass all cameras
    final file = await context.push<File?>(
      RoutesName.cameraView,
      extra: cameras,
    );

    return file;
  } catch (e) {
    print("Error opening camera: $e");
    return null;
  }
}

void showImagePickerDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: "Choose Options",
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
              const SizedBox(height: 10),
              const Divider(),

              // Pick from Gallery
              ListTile(
                leading: const Icon(Icons.photo),
                title: CustomText(
                  text: "Pick from Gallery",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () async {
                  final file = await pickFromGallery();
                  if (file != null) {
                    print('Gallery picked image: $file');
                    context.read<ProfilePicCubit>().setImage(file);
                  }
                  context.pop();
                },
              ),

              const Divider(),

              // Take from Camera
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: CustomText(
                  text: "Take From Camera",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                onTap: () async {
                  final xfile = await openCameraFlow(context);
                  if (xfile != null) {
                    final file = File(xfile.path);
                    print('Camera picked image: $file');
                    context.read<ProfilePicCubit>().setImage(file);
                  }
                  context.pop();
                },
              ),

              const Divider(),

              // Remove Image Option (if image exists)
              BlocBuilder<ProfilePicCubit, ProfilePicState>(
                builder: (context, state) {
                  if (state.imageFile != null) {
                    return ListTile(
                      leading: const Icon(Icons.delete, color: Colors.red),
                      title: CustomText(
                        text: "Remove Image",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.red,
                      ),
                      onTap: () {
                        context.read<ProfilePicCubit>().removeImage();
                        context.pop();
                        Fluttertoast.showToast(msg: 'Image removed');
                      },
                    );
                  }
                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

void openWardBottomSheet(
  BuildContext context,
  List<GetStudentData> children,
  int selectedChildIndex,
  ValueChanged<int> onSelect,
) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) {
      return SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// 🔹 Handle
              Container(
                height: 4,
                width: 40,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const Text(
                "Select Ward",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 12),

              /// 🔹 Student List
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: children.length,
                  separatorBuilder: (_, __) => const Divider(),
                  itemBuilder: (context, index) {
                    final child = children[index];

                    return InkWell(
                      onTap: () {
                        context.read<GetStudentCubit>().selectStudent(index);
                        Navigator.pop(context); // ✅ close sheet
                      },
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundColor: Colors.grey.shade200,
                            child: ClipOval(
                              child: CachedNetworkImage(
                                imageUrl: child.photo ?? '',
                                fit: BoxFit.cover,
                                width: 44,
                                height: 44,
                                errorWidget: (_, __, ___) =>
                                    const Icon(Icons.person, size: 20),
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${child.firstName} ${child.lastName}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Class ${child.className}-${child.sectionName}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          if (selectedChildIndex == index)
                            Container(
                              height: 20,
                              width: 20,
                              decoration: const BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  context.push(RoutesName.admsnForm);
                },
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.shineBlue,
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Add another ward",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

String? formatApiDob(String? dob) {
  if (dob == null || dob.trim().isEmpty) return null;

  try {
    final inputFormat = DateFormat('dd/MM/yyyy');
    final outputFormat = DateFormat('yyyy-MM-dd');

    DateTime date = inputFormat.parseStrict(dob);
    return outputFormat.format(date);
  } catch (e) {
    debugPrint('DOB format error: $e');
    return null;
  }
}

String formatDateToReadable(String? dateString) {
  if (dateString == null || dateString.isEmpty) return '';

  DateTime? parsedDate;

  try {
    parsedDate = DateTime.parse(dateString);
  } catch (_) {}

  // 🔹 Try dd/MM/yyyy or dd-MM-yyyy
  if (parsedDate == null) {
    try {
      final cleaned = dateString.replaceAll('-', '/');
      parsedDate = DateFormat('dd/MM/yyyy').parse(cleaned);
    } catch (_) {}
  }

  // 🔹 If still null, return original string
  if (parsedDate == null) return dateString;

  return DateFormat('dd MMM, yyyy').format(parsedDate);
}

String getGreeting() {
  final hour = DateTime.now().hour;
  if (hour < 12) return 'Good Morning';
  if (hour < 17) return 'Good Afternoon';
  return 'Good Evening';
}

Drawer buildAppDrawer(BuildContext context) {
  return Drawer(
    child: Column(
      children: [
        /// 🔥 SCROLLABLE CONTENT
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                _drawerHeader(context),
                const SizedBox(height: 25),
                _drawerMenu(context),
              ],
            ),
          ),
        ),

        /// 🔥 FIXED FOOTER
        _drawerFooter(context),
      ],
    ),
  );
}

Widget _drawerFooter(BuildContext context) {
  return SafeArea(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(),

          CustomText(
            text: 'Sindon Great Minds International School',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.shineBlue,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 4),

          const Text(
            'Chuliana, Rohtak, Haryana, India',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          ),

          const SizedBox(height: 4),

          InkWell(
            onTap: () {
              ReusableMethods.makePhoneCall('+918222822055');
            },
            child: const Text(
              '📞 +91 8222822055',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _drawerMenu(BuildContext context) {
  return Column(
    children: [
      _menuItem(context, Icons.payment, 'Pay Fee', RoutesName.paymentHistory),
      const Divider(),
      _menuItem(
        context,
        CupertinoIcons.info_circle,
        'About Us',
        RoutesName.aboutUs,
      ),
      const Divider(),
      _menuItem(context, CupertinoIcons.person, 'Profile', RoutesName.profile),
      const Divider(),
      _menuItem(context, CupertinoIcons.photo, 'Gallery', RoutesName.gallery),
      const Divider(),
      _menuItem(
        context,
        LucideIcons.bell,
        'Notifications',
        RoutesName.notifications,
      ),
      const Divider(),
      _menuItem(context, Icons.support_agent, 'Support', RoutesName.support),
      const Divider(),
      BlocConsumer<LogoutCubit, LogOutStates>(
        listener: (context, state) {
          // if(state is LogOutSuccessState){
          // final result = state.logOutModel;
          // Fluttertoast.showToast(msg: result['message']);
          // }
          if (state is LogOutErrorState) {
            final err = state.err;
            Fluttertoast.showToast(msg: err);
          }
        },

        builder: (context, state) => _menuItem(
          context,
          Icons.logout,
          'Logout',
          RoutesName.login,
          replace: true,
        ),
      ),
    ],
  );
}

Widget _menuItem(
  BuildContext context,
  IconData icon,
  String title,
  String route, {
  bool replace = false,
}) {
  final size = MediaQuery.of(context).size;
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
    child: InkWell(
      onTap: () {
        if (title == 'Logout') {
          context.read<LogoutCubit>().logout(context: context);
        }

        replace ? context.pushReplacement(route) : context.push(route);
      },
      child: Row(
        children: [
          Container(
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: Icon(icon, size: 18),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: CustomText(
              text: title,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    ),
  );
}

Widget _drawerHeader(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
    child: Stack(
      children: [
        Positioned(
          right: 0,
          top: 25,
          child: InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.close, size: 22),
          ),
        ),

        /// USER INFO
        Padding(
          padding: const EdgeInsets.only(top: 20), // push below close icon
          child: Row(
            children: [
              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/sindon_icon.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: '${getGreeting()} 😊',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 2.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.phone_android, size: 14),
                        SizedBox(width: 5),
                        CustomText(
                          text:
                              context.read<MatchOtpCubit>().mobileNum ??
                              'XXXXXXXXXX',
                          fontSize: responsiveFont(context, 16),
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

void openSelectionDialog({
  required BuildContext context,
  required String title,
  required List<dynamic> items,
  required int? selectedId,
  required Function(int id, String name) onSelected,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: 220),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),

                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (_, index) {
                      final item = items[index];
                      final isSelected = item['id'] == selectedId;

                      return InkWell(
                        onTap: () {
                          onSelected(item['id'], item['name']);

                          Navigator.pop(context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 4,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item['name'],
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                const Icon(
                                  Icons.check,
                                  color: Colors.blue,
                                  size: 18,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

void shareImage(String imageUrl) {
  Share.share(imageUrl);
}

Future<void> selectDate(
  BuildContext context,
  TextEditingController controller,
) async {
  final DateTime? picked = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(1900),
    lastDate: DateTime.now(),
    builder: (context, child) {
      return Theme(
        data: ThemeData.light().copyWith(
          colorScheme: ColorScheme.light(
            primary: AppColors.shineBlue,
            onPrimary: Colors.white,
          ),
          dialogBackgroundColor: Colors.white,
        ),
        child: child!,
      );
    },
  );
  if (picked != null) {
    final formattedDate = DateFormat('dd/MM/yyyy').format(picked);
    controller.text = formattedDate;
  }
}

// Form Validation Functions
String? validateRequired(String? value, String fieldName) {
  if (value == null || value.isEmpty) {
    return '$fieldName is required';
  }
  return null;
}

void showConfirmDialog(
  BuildContext context,
  Widget? child,
  VoidCallback? onTap,
) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.shineBlue,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 7,
                    ),
                    child: Center(
                      child: CustomText(
                        text: 'Confirm',
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  top: 5,

                  child: Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: InkWell(
                      child: const Icon(Icons.close, color: Colors.white),
                      onTap: () => Navigator.pop(context),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // 📝 CONFIRMATION TEXT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: child,
            ),

            const SizedBox(height: 20),

            // 🔘 BUTTONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.shineBlue,
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();

                        Future.delayed(const Duration(seconds: 1), () {
                          onTap?.call();
                        });
                      },
                      child: const Text(
                        'Confirm',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

double responsiveFont(BuildContext context, double size) {
  double scale = MediaQuery.of(context).size.width / 375;
  return (size * scale).clamp(size * 0.9, size * 1.2);
}

String formatTextDate(String? date) {
  if (date == null || date.trim().isEmpty) return 'N/A';

  try {
    DateTime dt =
        DateTime.tryParse(date) ??
        DateFormat('dd-MM-yyyy').parse(date, true) ??
        DateFormat('dd/MM/yyyy').parse(date, true) ??
        DateFormat('yyyy/MM/dd').parse(date, true) ??
        DateFormat('dd MMM yyyy').parse(date, true) ??
        DateFormat('MMM dd, yyyy').parse(date, true);

    return DateFormat('EEEE, dd MMM, yyyy').format(dt);
  } catch (_) {
    return 'Invalid date';
  }
}

String listToCommaString(List<String>? items) {
  if (items == null || items.isEmpty) return '';

  return items.where((e) => e.trim().isNotEmpty).join(', ');
}

String getTextAfterSpace(String? value) {
  if (value == null || value.trim().isEmpty) return '';

  final parts = value.trim().split(' ');
  if (parts.length <= 1) return '';

  return parts.sublist(1).join(' ');
}

String getTextBeforeSpace(String? value) {
  if (value == null || value.trim().isEmpty) return '';

  return value.split(' ').first;
}

Map<String, String> parseNotificationDateTime(String createdAt) {
  // "20-01-2026 15:24 PM"
  final parts = createdAt.split(' ');

  // Date part
  final datePart = parts[0]; // 20-01-2026

  // Time part
  final timePart = parts[1]; // 15:24

  final hourMinute = timePart.split(':');
  int hour = int.parse(hourMinute[0]);
  final minute = hourMinute[1];

  String period = 'AM';

  if (hour >= 12) {
    period = 'PM';
    if (hour > 12) hour -= 12;
  } else if (hour == 0) {
    hour = 12;
  }

  final formattedTime = '$hour:$minute $period';

  return {
    "date": datePart.replaceAll('-', '/'), // 20-01-2026 to 20/01/2026
    "time": formattedTime, // 3:24 PM
  };
}

void showErrorOverlay(BuildContext context, String err) {
  late OverlayEntry overlayEntry;

  overlayEntry = OverlayEntry(
    builder: (context) => Material(
      color: Colors.black.withOpacity(0.5),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                err,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  overlayEntry.remove();
                  Navigator.of(context).pop(); // back screen
                },
                child: const Text("Back"),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  Overlay.of(context).insert(overlayEntry);
}
