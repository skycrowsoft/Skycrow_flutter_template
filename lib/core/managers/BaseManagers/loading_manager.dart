import 'dart:developer';
import 'package:flutter/material.dart';

import '../../utils/Components/empty/empty_widgets.dart';
import '../../utils/Components/loaders/full_screen_loader_widget.dart';
import '../../localization/app_localization_keys.dart';

mixin LoadingManager {
  void runChangeState();

  // Translator provideTranslate();

  String? message;
  bool isLoading = false;
  bool isLoadingWithMessage = false;
  bool isLottieLoading = false;
  String? lottie;

  void showLoading() async {
    if (!isLoading) {
      isLoading = true;
      log('showLoading : $isLoading');
      runChangeState();
    }
  }

  void hideLoading() async {
    if (isLoading) {
      isLoading = false;
      runChangeState();
    }
  }

  void showMessageLoading({String? message}) async {
    this.message = message ?? plzWaitMsg();
    if (!isLoadingWithMessage) {
      isLoadingWithMessage = true;
      runChangeState();
    }
  }

  void showLottieFileLoading({
    required String message,
    required String lottieFile,
  }) async {
    this.message = message;
    lottie = lottieFile;
    if (!isLottieLoading) {
      isLottieLoading = true;

      runChangeState();
    }
  }

  void hideMessageLoading() async {
    if (isLoadingWithMessage) {
      isLoadingWithMessage = false;
      runChangeState();
    }
  }

  void hideLottieFileLoading() async {
    if (isLottieLoading) {
      isLottieLoading = false;
      runChangeState();
    }
  }

  void hideAnyLoading() {
    hideLoading();
    hideMessageLoading();
  }

  Widget loadingManagerWidget() {
    if (isLoading) {
      return customLoadingWidget();
    } else if (isLoadingWithMessage) {
      return customLoadingMessageWidget(message!);
    } else {
      return const EmptyWidget();
    }
  }

  /// use this method if you want to change the default loading widget
  Widget customLoadingWidget() {
    return FullScreenLoaderWidget.onlyAnimation();
  }

  /// use this method if you want to change the default loading widget with
  /// it's message
  /// [message] --> refer to the message that you want to display
  /// that already submitted using [showMessageLoading]
  Widget customLoadingMessageWidget(String message) {
    return FullScreenLoaderWidget.message(message);
  }

  String plzWaitMsg() => LocalizationKeys.plzWait;
}
