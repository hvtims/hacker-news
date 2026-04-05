import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebbiewScreen extends StatefulWidget {
  const WebbiewScreen({super.key, required this.url});

  final String url;

  @override
  State<WebbiewScreen> createState() => _WebbiewScreenState();
}

class _WebbiewScreenState extends State<WebbiewScreen> {
  late final WebViewController _controller;
  late final Uri? _uri;

  @override
  void initState() {
    super.initState();
    _uri = Uri.tryParse(widget.url);

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted);

    if (_uri != null &&
        (_uri!.hasScheme &&
            (_uri!.scheme == 'http' || _uri!.scheme == 'https'))) {
      _controller.loadRequest(_uri!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isValidUrl =
        _uri != null &&
        _uri!.hasScheme &&
        (_uri!.scheme == 'http' || _uri!.scheme == 'https');

    return Scaffold(
      appBar: AppBar(title: const Text('WebView')),
      body: isValidUrl
          ? WebViewWidget(controller: _controller)
          : const Center(child: Text('Unable to open this story link.')),
    );
  }
}
