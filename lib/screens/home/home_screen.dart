import 'package:flutter/material.dart';

import '../../widgets/widgets.dart';
import 'widgets/home_content.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const PrimaryAppBar(titleText: 'Zynact Template'),
    body: const SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: HomeContent(),
        ),
      ),
    ),
  );
}
