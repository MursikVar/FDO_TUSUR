import 'package:flutter/material.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class ProjectTextButton extends StatelessWidget {
  final Function()? onPressed;
  final String text;

  ProjectTextButton({
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: this.onPressed,
      child: ProjectText(
        text: this.text,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: ProjectColors.blue,
      ),
    );
  }
}
