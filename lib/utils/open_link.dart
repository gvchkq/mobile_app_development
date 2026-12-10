import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openWindMap(BuildContext context) async {
  final uri = Uri.parse('https://www.windy.com');
  final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Не удалось открыть карту ветров')),
    );
  }
}