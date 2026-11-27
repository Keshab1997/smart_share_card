import 'package:flutter/material.dart';

/// Visual branding attached to every exported share card.
@immutable
class ShareCardBrand {
  const ShareCardBrand({
    required this.appName,
    this.tagline,
    this.footerCta = 'Available on Google Play',
    this.playStoreUrl,
    this.gradientColors = const <Color>[
      Color(0xFF0F172A),
      Color(0xFF1E293B),
      Color(0xFF1D4ED8),
    ],
    this.accentColor = const Color(0xFF38BDF8),
    this.icon = Icons.auto_awesome_rounded,
  });

  final String appName;
  final String? tagline;
  final String footerCta;
  final String? playStoreUrl;
  final List<Color> gradientColors;
  final Color accentColor;
  final IconData icon;
}
