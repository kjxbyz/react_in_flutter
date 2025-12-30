import 'package:flutter/material.dart';

import 'in_app_webview.dart';

class FindDetailScreen extends StatelessWidget {
  const FindDetailScreen({required this.id, required this.title, super.key});

  final String id;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), centerTitle: true),
      body: InAppWebview(
        url: 'https://react-in-flutter.kimmy-6fa.workers.dev/details/$id',
        title: title,
      ),
    );
  }
}
