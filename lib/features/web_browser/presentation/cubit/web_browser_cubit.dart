import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:test_shop/features/web_browser/presentation/cubit/web_browser_state.dart';

class WebBrowserCubit extends Cubit<WebBrowserState> {
  late final WebViewController controller;

  WebBrowserCubit() : super(WebBrowserInitial()) {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            emit(WebBrowserLoading(progress: progress));
          },
          onPageStarted: (String url) {
            emit(const WebBrowserLoading(progress: 0));
          },
          onPageFinished: (String url) {
            emit(WebBrowserLoaded());
          },
          onWebResourceError: (WebResourceError error) {
            emit(WebBrowserError(message: error.description));
          },
        ),
      )
      ..loadRequest(Uri.parse('https://google.com'));
  }

  void goBack() async {
    if (await controller.canGoBack()) {
      controller.goBack();
    }
  }

  void goForward() async {
    if (await controller.canGoForward()) {
      controller.goForward();
    }
  }

  void reload() {
    controller.reload();
  }
}

