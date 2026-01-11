import 'package:flutter/material.dart';
import 'prevision_interface.dart';

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Application Météo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const PrevisionInterface(),
      debugShowCheckedModeBanner: false,
    );
  }
}
