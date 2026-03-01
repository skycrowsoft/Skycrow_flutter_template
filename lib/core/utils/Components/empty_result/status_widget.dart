import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/base_stateless_widget.dart';

// ignore: must_be_immutable
class StatusWidget extends BaseStatelessWidget {
  final String image;
  final String title;
  final String description;
  final String buttonTitle;
  final VoidCallback onAction;
  final Widget? bottomWidget;

  StatusWidget.noMessage(
      {super.key,
      this.image = "",
      this.title = "",
      this.description = "",
      this.buttonTitle = "",
      this.bottomWidget,
      required this.onAction});


  StatusWidget.lostConnection(
      {super.key,
      this.image = "",
      this.title = "",
      this.description = "",
      this.buttonTitle = "",
      this.bottomWidget,
      required this.onAction});

  StatusWidget.notFound(
      {super.key,
      this.image = "",
      this.title = "",
      this.description = "",
      this.buttonTitle = "",
      this.bottomWidget,
      required this.onAction});

  StatusWidget.searchNotFound(
      {super.key,
      this.image = "",
      this.title = "",
      this.description = "",
      this.buttonTitle = "",
      this.bottomWidget,
      required this.onAction});

  StatusWidget.noNotification(
      {super.key,
      this.image = "",
      this.title = "",
      this.description =
         "",
      this.buttonTitle ="",
      this.bottomWidget,
      required this.onAction});

  @override
  Widget baseBuild(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 50, left: 30.w, right: 30.w),
      child: Column(
        children: [

        ],
      ),
    );
  }
}
