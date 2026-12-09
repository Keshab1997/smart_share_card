import 'package:flutter/material.dart';

/// Brand palette for exported share cards.
///
/// A share card is a **PNG artifact**, not live UI: it is rendered to bytes and
/// posted to WhatsApp/Status, where no widget `Theme` is in scope and no
/// `ColorScheme` exists. These values are therefore exported brand data rather
/// than hardcoded widget colours — they live here, in one named token file,
/// instead of inline in widget code.
///
/// Widgets must never re-declare them; use [ShareCardBrand] (which defaults to
/// these tokens) or a `Theme.of(context)` token for anything on-screen.
@immutable
class ShareCardTokens {
  const ShareCardTokens._();

  /// Deep slate — the card's base surface in every gradient template.
  static const Color brandSlate900 = Color(0xFF0F172A);

  /// Lighter slate, second gradient stop.
  static const Color brandSlate800 = Color(0xFF1E293B);

  /// Primary brand blue, gradient end.
  static const Color brandBlue700 = Color(0xFF1D4ED8);

  /// Bright accent (borders, badges, icon tint).
  static const Color brandSky400 = Color(0xFF38BDF8);

  /// Default gradient ramp for [ShareCardBrand.gradientColors].
  static const List<Color> defaultGradient = <Color>[
    brandSlate900,
    brandSlate800,
    brandBlue700,
  ];
}
