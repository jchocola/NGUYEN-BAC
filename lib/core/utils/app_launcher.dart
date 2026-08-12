import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_logger.dart';

/// Centralized helper for opening external links (RULE.md §42).
class AppLauncher {
  AppLauncher._();

  static Future<void> openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) {
      AppLogger.warning('Invalid URL: $url');
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        AppLogger.warning('Could not launch URL: $url');
      }
    } catch (e) {
      AppLogger.error('Failed to launch URL: $url', e);
    }
  }

  static Future<void> openEmail(String email) => openUrl('mailto:$email');

  /// Opens a URL and shows a SnackBar in case of failure.
  static Future<void> openUrlWithFeedback(
    BuildContext context,
    String url, {
    String? failureMessage,
  }) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;

    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(failureMessage ?? 'Could not open link.')),
      );
    }
  }
}
