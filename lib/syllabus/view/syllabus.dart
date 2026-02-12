import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sindon_edu_app/widgets/animation_menu.dart';

import '../../utils/helper_methods.dart';
import '../../utils/router/router_name/router_name.dart';
import '../../widgets/customText.dart';
import '../../widgets/selection_box.dart';
import 'syllabus_detail.dart';

class SyllabusScreen extends StatefulWidget {
  const SyllabusScreen({super.key});

  @override
  State<SyllabusScreen> createState() => _SyllabusScreenState();
}

class _SyllabusScreenState extends State<SyllabusScreen>
    with TickerProviderStateMixin {
  late AnimationController _itemController;
  bool isClass = false;
  bool isSection = false;
  int selectedChildIndex = 0;
  final Map<String, dynamic> studentSyllabusApi = {
    "status": true,
    "message": "Syllabus fetched successfully",
    "data": {
      "parentId": 1001,
      "parentName": "Mr. Rajesh Sharma",

      "children": [
        {
          "studentId": 501,
          "studentName": "Aarav Sharma",
          "class": "9C",
          "section": "C",
          "rollNo": 23,
          "academicYear": "2025-26",
          "profilePicUrl": "https://randomuser.me/api/portraits/men/32.jpg",

          "syllabus": [
            {
              "subject": "Mathematics",
              "teacher": "Mr. R. Verma",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class9/maths_syllabus.pdf",
            },
            {
              "subject": "Science",
              "teacher": "Mrs. P. Singh",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class9/science_syllabus.pdf",
            },
            {
              "subject": "English",
              "teacher": "Ms. Neha Kapoor",
              "fileType": "docx",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class9/english_syllabus.docx",
            },
            {
              "subject": "Social Science",
              "teacher": "Mr. A. Mishra",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class9/sst_syllabus.pdf",
            },
          ],
        },

        {
          "studentId": 502,
          "studentName": "Anaya Sharma",
          "class": "7A",
          "section": "A",
          "rollNo": 11,
          "academicYear": "2025-26",
          "profilePicUrl": "https://randomuser.me/api/portraits/women/44.jpg",

          "syllabus": [
            {
              "subject": "Mathematics",
              "teacher": "Mrs. Kavita Jain",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class7/maths_syllabus.pdf",
            },
            {
              "subject": "Science",
              "teacher": "Mr. S. Malhotra",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class7/science_syllabus.pdf",
            },
            {
              "subject": "English",
              "teacher": "Ms. Ritu Sharma",
              "fileType": "docx",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class7/english_syllabus.docx",
            },
            {
              "subject": "Hindi",
              "teacher": "Mr. D. Pandey",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class7/hindi_syllabus.pdf",
            },
          ],
        },

        {
          "studentId": 503,
          "studentName": "Vivaan Sharma",
          "class": "5B",
          "section": "B",
          "rollNo": 7,
          "academicYear": "2025-26",
          "profilePicUrl": "https://randomuser.me/api/portraits/men/12.jpg",

          "syllabus": [
            {
              "subject": "Mathematics",
              "teacher": "Mrs. Sunita Rao",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class5/maths_syllabus.pdf",
            },
            {
              "subject": "EVS",
              "teacher": "Mr. P. Khanna",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class5/evs_syllabus.pdf",
            },
            {
              "subject": "English",
              "teacher": "Ms. Alka Verma",
              "fileType": "docx",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class5/english_syllabus.docx",
            },
            {
              "subject": "Hindi",
              "teacher": "Mrs. Meena Joshi",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class5/hindi_syllabus.pdf",
            },
            {
              "subject":
                  "Computer Fundamentals and Applications and programming",
              "teacher": "Mr. Vasudev Joshi",
              "fileType": "pdf",
              "fileUrl":
                  "https://school-demo-files.s3.ap-south-1.amazonaws.com/class5/hindi_syllabus.pdf",
            },
          ],
        },
      ],
    },
  };

  final List<String> classList = [
    'Playgroup',
    'Nursery',
    'LKG',
    'UKG',
    'Class 1',
    'Class 2',
    'Class 3',
    'Class 4',
    'Class 5',
    'Class 6',
    'Class 7',
    'Class 8',
    'Class 9',
    'Class 10',
    'Class 11',
    'Class 12',
  ];

  final List<String> sectionList = ['A', 'B', 'C', 'D', 'E'];
  String selectedClass = '';
  String selectedSection = '';

  @override
  void initState() {
    super.initState();

    // default selection
    selectedClass = classWiseSyllabusApi['data'][0]['class'];
    selectedSection = sectionList.first;
    _itemController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    );

    _itemController.forward();
  }

  final Map<String, dynamic> classWiseSyllabusApi = {
    "status": true,
    "message": "Class wise syllabus fetched successfully",
    "data": [
      {
        "class": "Playgroup",
        "subjects": [
          {
            "subject": "Rhymes",
            "teacher": "Ms. Rina",

            /// ✅ SUBJECT LEVEL FILE
            "fileType": "pdf",
            "fileUrl": "https://morth.nic.in/sites/default/files/dd12-13_0.pdf",

            "units": [
              {
                "unitNo": 1,
                "title": "Twinkle Twinkle Little Star",
                "description": "Learning rhyme with actions",
              },
              {
                "unitNo": 2,
                "title": "Johny Johny Yes Papa",
                "description": "Fun rhyme and expressions",
              },
            ],
          },
        ],
      },

      {
        "class": "Class 5",
        "subjects": [
          {
            "subject": "Mathematics",
            "teacher": "Mrs. Sunita Rao",
            "fileType": "pdf",
            "fileUrl":
                "https://school-demo-files.s3.ap-south-1.amazonaws.com/class5/maths/maths_syllabus.pdf",

            "units": [
              {
                "unitNo": 1,
                "title": "Numbers and Place Value",
                "description": "Large numbers and operations",
              },
              {
                "unitNo": 2,
                "title": "Fractions and Decimals",
                "description": "Basics of fractions and decimals",
              },
              {
                "unitNo": 3,
                "title": "Geometry",
                "description": "Lines, angles and shapes",
              },
            ],
          },

          {
            "subject": "EVS",
            "teacher": "Mr. P. Khanna",
            "fileType": "pdf",
            "fileUrl":
                "https://school-demo-files.s3.ap-south-1.amazonaws.com/class5/evs/evs_syllabus.pdf",

            "units": [
              {
                "unitNo": 1,
                "title": "Plants and Animals",
                "description": "Living world around us",
              },
              {
                "unitNo": 2,
                "title": "Our Environment",
                "description": "Save nature and resources",
              },
            ],
          },
        ],
      },

      {
        "class": "Class 9",
        "subjects": [
          {
            "subject": "Science",
            "teacher": "Mrs. P. Singh",
            "fileType": "pdf",
            "fileUrl":
                "https://school-demo-files.s3.ap-south-1.amazonaws.com/class9/science/science_syllabus.pdf",

            "units": [
              {
                "unitNo": 1,
                "title": "Matter in Our Surroundings",
                "description": "States of matter and changes",
              },
              {
                "unitNo": 2,
                "title": "Is Matter Around Us Pure",
                "description": "Mixtures and solutions",
              },
              {
                "unitNo": 3,
                "title": "Atoms and Molecules",
                "description": "Basic chemistry concepts",
              },
            ],
          },
        ],
      },
    ],
  };
  @override
  void dispose() {
    _itemController.dispose();
    super.dispose();
  }

  Map<String, dynamic>? getSelectedClassSyllabus() {
    final List list = classWiseSyllabusApi['data'];

    try {
      return list.firstWhere((e) => e['class'] == selectedClass);
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: CustomText(
          text: 'Syllabus',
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

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: 'Choose your class and section',
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Class',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),

                      /// CLASS
                      InkWell(
                        onTap: () {
                          // openSelectionDialog(
                          //   context: context,
                          //   title: 'Select Class',
                          //   items: classList,
                          //   selectedValue: selectedClass,
                          //   onSelected: (value) {
                          //     setState(() {
                          //       selectedClass = value;
                          //     });
                          //   },
                          // );
                          // openSelectionDialog(
                          //   context: context,
                          //   title: 'Select Section',
                          //   items: sectionList,
                          //   selectedValue: selectedSection,
                          //   onSelected: (value) {
                          //     setState(() {
                          //       selectedSection = value;
                          //     });
                          //   },
                          // );
                        },
                        child: SelectionBox(value: selectedClass),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Select Section',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),

                      /// SECTION
                      InkWell(
                        onTap: () {},
                        child: SelectionBox(value: selectedSection),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Builder(
                builder: (_) {
                  final classData = getSelectedClassSyllabus();

                  if (classData == null) {
                    return const Center(
                      child: Text(
                        'No syllabus available for this class',
                        style: TextStyle(fontSize: 14),
                      ),
                    );
                  }

                  final List subjects = classData['subjects'];

                  return ListView.builder(
                    itemCount: subjects.length,
                    itemBuilder: (_, index) {
                      return InkWell(
                        onTap: () {
                          context.push(
                            RoutesName.syllabusDetail,
                            extra: subjects[index],
                          );
                        },
                        child: AnimatedMenuItem(
                          index: index,
                          totalItems: subjects.length,
                          controller: _itemController,
                          child: subjectSyllabusCard(subjects[index]),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================== DIALOG ==================

  Widget subjectSyllabusCard(Map subject) {
    final List units = subject['units'] ?? [];

    if (units.isEmpty) return const SizedBox();

    final Map firstUnit = units.first;

    final bool hasFile =
        firstUnit['fileUrl'] != null &&
        firstUnit['fileUrl'].toString().isNotEmpty;

    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// SUBJECT TITLE
              Row(
                children: [
                  Expanded(
                    child: CustomText(
                      text: subject['subject'],
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              /// TEACHER
              Text(
                'Teacher: ${subject['teacher']}',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),

              const SizedBox(height: 10),

              /// UNIT TITLE
              Text(
                'Unit ${firstUnit['unitNo']} : ${firstUnit['title']}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 8),

              /// 🔹 3 POINTS ONLY
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  syllabusPoint(firstUnit['description']),
                  syllabusPoint('Concept explanation'),
                  syllabusPoint('Practice & revision'),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          right: 15,
          top: 10,
          child: InkWell(
            onTap: () {
              context.push(RoutesName.syllabusDetail, extra: subject);
            },

            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade100,
              ),
              child: Center(child: Icon(Icons.keyboard_arrow_right, size: 20)),
            ),
          ),
        ),
      ],
    );
  }

  Widget syllabusPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: TextStyle(fontSize: 14)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }
}
