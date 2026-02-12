import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';

import '../../utils/router/router_name/router_name.dart';
import '../../widgets/animation_menu.dart';
import '../../widgets/customText.dart';

class SyllabusDetail extends StatelessWidget {
  const SyllabusDetail({super.key, required this.subject});
  final Map subject;

  String buildShareText(Map subject) {
    final List units = subject['units'] ?? [];

    String text = '📘 Subject: ${subject['subject']}\n';
    text += '👩‍🏫 Teacher: ${subject['teacher']}\n\n';

    for (var unit in units) {
      text += 'Unit ${unit['unitNo']}: ${unit['title']}\n';
      text += '${unit['description']}\n';

      final List<String> topics =
          unit['topics'] ??
          ['Concept explanation', 'Examples & practice', 'Revision questions'];

      for (var t in topics) {
        text += '• $t\n';
      }
      text += '\n';
    }

    if (subject['fileUrl'] != null &&
        subject['fileUrl'].toString().isNotEmpty) {
      final String fileUrl = subject['fileUrl'];
      final String fileName = fileUrl.split('/').last;

      text += '📎 Attachment: $fileName\n';
      text += '🔗 Download Link: $fileUrl\n';
    }

    return text;
  }

  @override
  Widget build(BuildContext context) {
    final List units = subject['units'] ?? [];

    /// collect all attachment names
    final String? fileUrl = subject['fileUrl'];
    final bool hasFile = fileUrl != null && fileUrl.toString().isNotEmpty;

    final String fileName = hasFile ? fileUrl.toString().split('/').last : '';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: CustomText(
          text: 'Syllabus Detail',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        centerTitle: true,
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

      /// 🔻 BOTTOM BUTTONS
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      final text = buildShareText(subject);
                      Share.share(text);
                    },
                    icon: const Icon(Icons.share),
                    label: const Text('Share'),
                  ),
                ),
              ),
              if (hasFile) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(LucideIcons.download),
                      label: const Text('Download'),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ScrollFadeIn(
          child: ListView(
            children: [
              Text(
                'Teacher: ${subject['teacher']}',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 20),

              /// 📘 UNITS LIST
              ...units.map((unit) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Unit ${unit['unitNo']} : ${unit['title']}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        unit['description'],
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  ),
                );
              }).toList(),

              /// 📎 ATTACHMENTS (AFTER LIST)
              if (hasFile) ...[
                const SizedBox(height: 25),
                const Divider(),
                const SizedBox(height: 10),

                const Text(
                  'Attachments',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),

                const SizedBox(height: 10),

                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.attach_file, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          fileName,
                          style: const TextStyle(fontSize: 13),
                          overflow: TextOverflow.ellipsis,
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
    );
  }
}
