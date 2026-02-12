import 'package:flutter/material.dart';

import '../../widgets/customText.dart';

class ScholarshipForm extends StatelessWidget {
  const ScholarshipForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomText(
          text: 'ScholarShip Form',
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
