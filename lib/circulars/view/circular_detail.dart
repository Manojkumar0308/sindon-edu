import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/utils/colors.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';
import 'package:sindon_edu_app/widgets/customText.dart';
import 'package:sindon_edu_app/widgets/custom_buttons.dart';

import '../../utils/router/router_name/router_name.dart';

class CircularDetail extends StatelessWidget {
  const CircularDetail({super.key, required this.circularData});
  final Map<String, dynamic> circularData;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final List attachments = circularData['attachments'] ?? [];
    final bool hasAttachments = attachments.isNotEmpty;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: 'Circular Info',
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
              child: Icon(LucideIcons.bell),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                (circularData['cover_image'] == "" ||
                        circularData['cover_image'] == null)
                    ? SizedBox.shrink()
                    : ScrollFadeIn(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          width: size.width,
                          height: size.height * 0.22,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: CachedNetworkImage(
                              imageUrl: circularData['cover_image'],
                              fit: BoxFit.cover,
                              placeholder: (context, url) =>
                                  CupertinoActivityIndicator(),
                              errorWidget: (context, url, error) {
                                return SizedBox.shrink();
                              },
                            ),
                          ),
                        ),
                      ),
                SizedBox(height: 15),
                ScrollFadeIn(
                  child: CustomText(
                    text: circularData['title'],
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScrollFadeIn(
                      child: CustomText(
                        text: 'Audience',
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 5),
                    ScrollFadeIn(
                      child: Icon(Icons.group, color: Colors.grey, size: 16),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                ScrollFadeIn(
                  child: CustomText(
                    text: (circularData['audience'] as List).join(' / '),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                    lineHeight: 1.3,
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScrollFadeIn(
                      child: CustomText(
                        text: 'Published By',
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 5),
                    ScrollFadeIn(
                      child: Icon(Icons.edit, color: Colors.grey, size: 14),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                ScrollFadeIn(
                  child: CustomText(
                    text: circularData['published_by'],
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                    lineHeight: 1.3,
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ScrollFadeIn(
                      child: CustomText(
                        text: 'Published Date',
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 5),
                    ScrollFadeIn(
                      child: Icon(Icons.event, color: Colors.grey, size: 14),
                    ),
                  ],
                ),
                SizedBox(height: 2),
                ScrollFadeIn(
                  child: CustomText(
                    text: formatDateToReadable(circularData['date']),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                    lineHeight: 1.3,
                  ),
                ),
                SizedBox(height: 15),
                ScrollFadeIn(
                  child: CustomText(
                    text: 'Description',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2),
                ScrollFadeIn(
                  child: CustomText(
                    text: circularData['description'],
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                    lineHeight: 1.3,
                  ),
                ),
                if (hasAttachments) ...[
                  SizedBox(height: 15),
                  SizedBox(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ScrollFadeIn(
                          child: CustomText(
                            text: 'Attachments',
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        ScrollFadeIn(
                          child: Container(
                            width: size.width,
                            height: 40,
                            color: Colors.grey.shade50,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15.0,
                              ),
                              child: Row(
                                children: [
                                  ScrollFadeIn(
                                    child: Icon(
                                      CupertinoIcons.paperclip,
                                      size: 16,
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                  const SizedBox(width: 10),

                                  /// file name
                                  Expanded(
                                    child: ScrollFadeIn(
                                      child: Text(
                                        circularData['attachments'][0]['file_name'],
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 15),
                                  ScrollFadeIn(
                                    child: Icon(
                                      Icons.keyboard_arrow_right,
                                      size: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: hasAttachments
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15.0,
                  vertical: 5,
                ),
                child: CustomButton(
                  color: AppColors.shineBlue,
                  borderRadius: 5,
                  child: CustomText(
                    text: 'Download',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            )
          : null,
    );
  }
}
