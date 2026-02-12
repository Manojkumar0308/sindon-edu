import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:gallery_saver_plus/gallery_saver.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sindon_edu_app/notifications/model/notification_model.dart';
import 'package:sindon_edu_app/utils/colors.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:sindon_edu_app/widgets/common_container.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import 'package:sindon_edu_app/widgets/custom_buttons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../utils/image_string.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/empty_widget.dart';
import '../../widgets/read_more_text.dart';
import '../bloc/notification_cubit.dart';
import '../bloc/notifications_states.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, this.isFromNoti = false});
  final bool? isFromNoti;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with TickerProviderStateMixin {
  late AnimationController _itemController;

  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    _itemController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );
    final cubit = context.read<NotificationCubit>();
    cubit.getNotifications(context: context);

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 100) {
        cubit.loadMore(context);
      }
    });
    _itemController.forward();
    super.initState();
  }

  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return RefreshIndicator(
      onRefresh: () async {
        await context.read<NotificationCubit>().getNotifications(
          context: context,
          refresh: true,
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              if (widget.isFromNoti == true) {
                context.go(RoutesName.dashboard); // stack reset
              } else {
                context.pop();
              }
            },
          ),
          title: CustomText(
            text: 'Notifications',
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        body: BlocBuilder<NotificationCubit, NotificationsStates>(
          builder: (context, state) {
            final cubit = context.read<NotificationCubit>();

            if (state is NotificationLoadingState) {
              return Skeletonizer(
                enabled: true,
                enableSwitchAnimation: true,
                justifyMultiLineText: true,
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      return AnimatedMenuItem(
                        index: index,
                        totalItems: 15,
                        controller: _itemController,
                        child: NotificationCard(
                          image: null,
                          title: null,
                          date: null,
                          message: null,
                          time: null,
                        ),
                      );
                    },
                    separatorBuilder: (_, __) => const Divider(),
                    itemCount: 15,
                  ),
                ),
              );
            }

            if (state is NotificationErrorState) {
              return SizedBox(
                height: size.height * 0.7,
                child: Center(
                  child: EmptyWidget(
                    size: size,
                    student: null,
                    text: state.err,
                    image: AppImages.error,
                    onTap: () {
                      final cubit = context.read<NotificationCubit>();
                      cubit.getNotifications(context: context);
                    },
                  ),
                ),
              );
            }
            if (state is NotificationSuccessState) {
              final notifications = cubit.notifications;

              if (notifications.isEmpty) {
                return SizedBox(
                  height: size.height * 0.7,
                  child: Center(
                    child: EmptyWidget(
                      size: size,
                      student: null,
                      text: "No notifications found",
                      image: AppImages.noData,
                      onTap: () {
                        context.read<NotificationCubit>().getNotifications(
                          context: context,
                        );
                      },
                    ),
                  ),
                );
              }
              return Padding(
                padding: const EdgeInsets.all(15.0),
                child: ListView.separated(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: notifications.length + (cubit.hasMore ? 1 : 0),
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    /// 🔄 Bottom Loader
                    if (index == notifications.length) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: AppColors.shineBlue,
                              strokeWidth: 2,
                            ),
                          ),
                        ),
                      );
                    }
                    // if (index == notifications.length) {
                    //   return const Padding(
                    //     padding: EdgeInsets.symmetric(vertical: 20),
                    //     child: Center(child: SizedBox()),
                    //   );
                    // }

                    final item = notifications[index];

                    return AnimatedMenuItem(
                      index: index,
                      totalItems: notifications.length,
                      controller: _itemController,
                      child: NotificationCard(
                        image: item.image ?? '',
                        title: item.title ?? 'N/A',
                        date: '${item.notificationDate}',
                        message: item.message ?? '',
                        time: ' ${item.notificationTime}',
                      ),
                    );
                  },
                ),
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.image,
    required this.title,
    required this.date,
    required this.message,
    required this.time,
  });

  final String? image;
  final String? title;
  final String? date;
  final String? message;
  final String? time;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return CommonContainer(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 10.0,
          right: 10,
          top: 10,
          bottom: 2,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Skeleton.leaf(
              child: InkWell(
                onTap: () {
                  if (image == null || image!.isEmpty) return;

                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (context) {
                      return _ImagePreviewDialog(imageUrl: image!);
                    },
                  );
                },

                child: Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CachedNetworkImage(
                      imageUrl: image ?? '',
                      height: 45,
                      width: 45,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => const Icon(
                        Icons.notifications,
                        color: AppColors.shineBlue,
                      ),
                      placeholder: (_, __) => Skeletonizer(
                        enabled: true,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomText(
                          text: title ?? 'N/A',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      CustomText(
                        text: date ?? '---',
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ReadMoreText(text: message ?? ''),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CustomText(
                        text: time ?? '---',
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePreviewDialog extends StatefulWidget {
  final String imageUrl;

  const _ImagePreviewDialog({required this.imageUrl});

  @override
  State<_ImagePreviewDialog> createState() => _ImagePreviewDialogState();
}

class _ImagePreviewDialogState extends State<_ImagePreviewDialog> {
  bool _isDownloading = false;

  Future<void> _downloadImage() async {
    try {
      setState(() => _isDownloading = true);

      final response = await http.get(Uri.parse(widget.imageUrl));
      final bytes = response.bodyBytes;

      final tempDir = await getTemporaryDirectory();
      final filePath =
          '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg';

      final file = File(filePath);
      await file.writeAsBytes(bytes);

      final success = await GallerySaver.saveImage(file.path);

      setState(() => _isDownloading = false);

      if (success == true) {
        Fluttertoast.showToast(msg: 'Image saved to gallery');
        Navigator.pop(context); // 👈 dialog close
      } else {
        Fluttertoast.showToast(msg: 'Failed to save image');
      }
    } catch (e) {
      setState(() => _isDownloading = false);
      Fluttertoast.showToast(msg: 'Download failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(16),
          child: Container(
            width: size.width * 0.85,
            height: size.height * 0.5,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: size.height * 0.4,

                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CachedNetworkImage(
                        imageUrl: widget.imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Skeletonizer(
                          enabled: true,
                          child: Container(color: Colors.grey.shade300),
                        ),
                        errorWidget: (_, __, ___) => const Center(
                          child: Icon(Icons.broken_image, size: 40),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      /// OUTLINED BUTTON — Close
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: AppColors.shineBlue),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: const Text(
                            'Close',
                            style: TextStyle(
                              color: AppColors.shineBlue,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 15),

                      /// ELEVATED BUTTON — Download
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _isDownloading ? null : _downloadImage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.shineBlue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          child: _isDownloading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'Download',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
