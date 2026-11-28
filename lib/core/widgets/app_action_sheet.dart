import 'package:flutter/material.dart';

class AppActionSheet extends StatelessWidget {
  const AppActionSheet({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(mainAxisSize: MainAxisSize.min, children: children),
    );
  }
}
