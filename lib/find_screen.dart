import 'package:flutter/material.dart';

import 'in_app_webview.dart';

class FindScreen extends StatefulWidget {
  const FindScreen({super.key});

  @override
  State<FindScreen> createState() => _FindScreenState();
}

class _FindScreenState extends State<FindScreen> {

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: InAppWebview(url: 'https://react-in-flutter.kimmy-6fa.workers.dev'),
    );
  }
}
