import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../TextApp/text_app.dart';

import 'package:emam/core/managers/ColorsManager/color_manager.dart';
import 'package:emam/core/managers/SizeManagers/font_size_manager.dart';
import 'package:emam/core/managers/SizeManagers/space_padding_manager.dart';


class AppCachedNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final Widget? placeholder;
  final BoxFit? boxFit;
  final String? title;
  final Color? circularColor;
  final double borderRadius;
  final double fontSize;
  final BoxBorder? border;
  final EdgeInsets? padding;

  const AppCachedNetworkImage({
    super.key,
    required this.imageUrl,
    this.placeholder,
    this.title,
    this.width,
    this.height,
    this.boxFit,
    this.border,
    this.circularColor,
    this.padding,
    this.borderRadius = 0,
    this.fontSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            border: border,
            borderRadius: BorderRadius.circular(borderRadius),
          ),

          child: Padding(
            padding: padding ?? EdgeInsets.zero,
            child: (imageUrl.split(".").last.toLowerCase() == "pdf")
                ? _pdfPreview(context)
                : ClipRRect(
                    borderRadius: BorderRadius.circular(borderRadius),
                    child: CachedNetworkImage(
                      height: height,
                      width: width,
                      imageUrl: imageUrl,
                      fit: boxFit,
                      progressIndicatorBuilder:
                          (context, url, downloadProgress) => Center(
                            child: CircularProgressIndicator(
                              value: downloadProgress.progress,
                              color: circularColor,
                            ),
                          ),
                      errorWidget: (context, url, error) =>
                          placeholder ?? const Icon(Icons.error),
                    ),
                  ),
          ),
        ),
        if (title != null) ...[
          Container(
            margin: EdgeInsets.symmetric(vertical: SpacePaddingManager.spacePaddingH20),
            child: Align(
              alignment: Alignment.topCenter,
              child: TextApp(
                text: title!,
                style: TextStyle(
                  color: ColorManager.black,
                  fontSize: FontSizeManager.fontSize16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  //
  Widget _pdfPreview(BuildContext context) {
    return InkWell(
      onTap: () => _openPdfFile(context),
      child: Align(
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: SpacePaddingManager.spacePaddingH10),
            Text(
              imageUrl.split("/").last,
              style: TextStyle(
                fontSize: fontSize,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openPdfFile(BuildContext context) async {
    try {
      if (await canLaunchUrlString(imageUrl)) {
        await launchUrlString(imageUrl, mode: LaunchMode.externalApplication);
      } else {}
    } catch (e) {
      // ignore: use_build_context_synchronously
    }
  }
}

class AppCachedNetworkImageProvider extends CachedNetworkImageProvider {
  final String imageUrl;

  const AppCachedNetworkImageProvider({
    required this.imageUrl,
    int? maxHeight,
    int? maxWidth,
  }) : super(imageUrl, maxHeight: maxHeight, maxWidth: maxWidth);
}
