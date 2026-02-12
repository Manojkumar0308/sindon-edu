import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/utils/helper_methods.dart';
import 'package:sindon_edu_app/utils/router/router_name/router_name.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';

import '../../widgets/common_container.dart';
import '../../widgets/customText.dart';

class CircularsScreen extends StatefulWidget {
  const CircularsScreen({super.key});

  @override
  State<CircularsScreen> createState() => _CircularsScreenState();
}

class _CircularsScreenState extends State<CircularsScreen>
    with TickerProviderStateMixin {
  late AnimationController _itemController;
  final List<Map<String, dynamic>> circularApi = [
    {
      "id": 1,
      "title": "Holiday Announcement",
      "description":
          "School will remain closed tomorrow due to heavy rainfall. Please stay safe and follow the instructions issued by local authorities.",
      "cover_image":
          "https://images.unsplash.com/photo-1501594907352-04cda38ebc29",

      "date": "12/10/2025",
      "published_by": "School Administration",
      "audience": ["Students", "Parents", "Staff"],
      "priority": "High",
      "is_read": false,

      "attachments": [
        {
          "file_name": "Rainfall_Notice.pdf",
          "file_type": "pdf",
          "file_size": "450 KB",
          "file_url": "https://schoolerp.com/files/rain_notice.pdf",
        },
      ],
    },

    {
      "id": 2,
      "title": "Computer Coding Event",
      "description":
          "An inter-school coding competition will be organized for classes 6 to 10. Interested students should register before Friday.",
      "cover_image":
          "https://images.unsplash.com/photo-1518770660439-4636190af475",

      "date": "11/10/2025",
      "published_by": "Computer Department",
      "audience": ["Students"],
      "priority": "Medium",
      "is_read": true,

      "attachments": [
        {
          "file_name": "Coding_Event_Details.pdf",
          "file_type": "pdf",
          "file_size": "1.2 MB",
          "file_url": "https://schoolerp.com/files/coding_event.pdf",
        },
      ],
    },

    {
      "id": 3,
      "title": "PTM Reminder",
      "description":
          "Parent Teacher Meeting is scheduled this Saturday. Kindly ensure your availability to discuss academic progress.",
      "cover_image":
          "https://images.unsplash.com/photo-1588072432836-e10032774350",

      "date": "10/10/2025",
      "published_by": "Academic Coordinator",
      "audience": ["Parents"],
      "priority": "High",
      "is_read": false,

      "attachments": [
        {
          "file_name": "PTM_Schedule.pdf",
          "file_type": "pdf",
          "file_size": "780 KB",
          "file_url": "https://schoolerp.com/files/ptm_schedule.pdf",
        },
      ],
    },

    {
      "id": 4,
      "title": "Mid-Term Exam Schedule",
      "description":
          "Mid-term examination schedule has been released. Students are advised to prepare accordingly.",
      "cover_image":
          "https://images.unsplash.com/photo-1524995997946-a1c2e315a42f",

      "date": "09/10/2025",
      "published_by": "Examination Cell",
      "audience": ["Students", "Parents"],
      "priority": "High",
      "is_read": true,

      "attachments": [
        {
          "file_name": "Exam_Schedule.pdf",
          "file_type": "pdf",
          "file_size": "980 KB",
          "file_url": "https://schoolerp.com/files/exam_schedule.pdf",
        },
      ],
    },
  ];
  @override
  void initState() {
    _itemController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        title: CustomText(
          text: 'Circulars',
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
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView.separated(
          itemCount: circularApi.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (context, index) {
            final item = circularApi[index];

            return AnimatedMenuItem(
              index: index,
              totalItems: circularApi.length,
              controller: _itemController,
              child: InkWell(
                onTap: () {
                  context.push(RoutesName.circularDetail, extra: item);
                },
                child: CommonContainer(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          border: Border.all(color: Colors.grey.shade100),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: CachedNetworkImage(
                            imageUrl: item['cover_image'],
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                CupertinoActivityIndicator(),
                            errorWidget: (context, url, error) {
                              return Image.asset(
                                'assets/images/circulars.png',
                                fit: BoxFit.contain,
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: CustomText(
                                    text: item['title'],
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 15),
                                CustomText(
                                  text: formatDateToReadable(item['date']),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey.shade500,
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),

                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: CustomText(
                                    text: item['description'],
                                    fontSize: 13,
                                    color: Colors.grey,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: 15),
                                InkWell(
                                  onTap: () {
                                    context.push(
                                      RoutesName.circularDetail,
                                      extra: item,
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 6.0),
                                    child: Container(
                                      height: 20,
                                      width: 20,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.grey.shade100,
                                      ),

                                      child: Center(
                                        child: Icon(
                                          Icons.keyboard_arrow_right,
                                          size: 18,
                                          // color: Colors.grey,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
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
