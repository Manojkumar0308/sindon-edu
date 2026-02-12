import 'package:flutter/material.dart';
import 'package:sindon_edu_app/widgets/customText.dart';

class ScholarshipTestView extends StatefulWidget {
  const ScholarshipTestView({super.key});

  @override
  State<ScholarshipTestView> createState() => _ScholarshipTestViewState();
}

class _ScholarshipTestViewState extends State<ScholarshipTestView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: 'ScholarShip Test',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
