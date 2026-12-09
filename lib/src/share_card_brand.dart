import 'package:flutter/material.dart';

import 'share_card_tokens.dart';

/// Visual branding attached to every exported share card.
@immutable
class ShareCardBrand {
  const ShareCardBrand({
    required this.appName,
    this.tagline,
    this.footerCta = 'Available on Google Play',
    this.playStoreUrl,
    this.gradientColors = ShareCardTokens.defaultGradient,
    this.accentColor = ShareCardTokens.brandSky400,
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
