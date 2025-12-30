import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';

import 'find_detail_screen.dart';
import 'main.dart';

class InAppWebview extends StatefulWidget {
  const InAppWebview({required this.url, this.title, super.key});

  final String url;
  final String? title;

  @override
  State<InAppWebview> createState() => _InAppWebviewState();
}

class _InAppWebviewState extends State<InAppWebview> {
  final GlobalKey webViewKey = GlobalKey();
  int progressState = 0;
  InAppWebViewController? webViewController;

  @override
  void dispose() {
    webViewController?.dispose();
    InAppWebViewController.clearAllCache();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
          visible: progressState != 100,
          child: Container(
            height: 4,
            width: width * progressState / 100,
            color: Colors.redAccent,
          ),
        ),
        Expanded(
          child: InAppWebView(
            key: webViewKey,
            initialUrlRequest: URLRequest(
              url: WebUri.uri(Uri.parse(widget.url)),
            ),
            initialSettings: InAppWebViewSettings(
              verticalScrollbarPosition:
                  VerticalScrollbarPosition.SCROLLBAR_POSITION_RIGHT,
              javaScriptEnabled: true,
              allowFileAccessFromFileURLs: true,
              allowUniversalAccessFromFileURLs: true,
              cacheEnabled: false,
              useShouldOverrideUrlLoading: true,
            ),
            onWebViewCreated: (controller) {
              webViewController = controller;
              WebviewInit(controller).init();
              setState(() {});
            },
            onTitleChanged: (c, v) {
              debugPrint(v);
            },
            onLoadStart: (controller, url) {
              debugPrint('加载开始=====>$url');
            },
            onLoadStop: (controller, url) async {},
            onReceivedError: (controller, url, error) {
              debugPrint(error.description);
            },
            onProgressChanged: (controller, progress) {
              debugPrint('webView 加载  $progress');
              progressState = progress;
              if (progress == 100) {
                webViewController?.getTitle().then((value) {
                  debugPrint(value);
                });
              }
              setState(() {});
            },
            onUpdateVisitedHistory: (controller, url, androidIsReload) {},
            onConsoleMessage: (controller, consoleMessage) {},
          ),
        ),
      ],
    );
  }
}

class WebviewInit {
  final InAppWebViewController? webViewController;

  const WebviewInit(this.webViewController);

  void init() {
    // 路由跳转
    _push();

    // 路由跳转
    _go();

    // 路由返回
    _pop();
  }

  void _push() {
    webViewController?.addJavaScriptHandler(
      handlerName: 'push',
      callback: (params) {
        final param = params[0];
        try {
          final result = jsonDecode(param) as Map<String, dynamic>?;
          final route = result?['route'] as String?;
          final data = result?['data'] as Map<String, dynamic>?;
          if (route == '/find-detail') {
            final id = data?['id'] ?? '';
            final title = data?['title'] ?? '';
            Navigator.of(globalNavigatorKey.currentContext!).push(
              MaterialPageRoute<void>(
                builder: (BuildContext context) =>
                    FindDetailScreen(id: id, title: title),
              ),
            );
          }
        } catch (error) {
          print('[PUSH]路由跳转发生异常: $error');
        }
      },
    );
  }

  void _go() {
    webViewController?.addJavaScriptHandler(
      handlerName: 'go',
      callback: (param) {
        var userId = param[0];
      },
    );
  }

  void _pop() {
    webViewController?.addJavaScriptHandler(
      handlerName: 'pop',
      callback: (param) {
        Navigator.of(globalNavigatorKey.currentContext!).pop();
      },
    );
  }
}
