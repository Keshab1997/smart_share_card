import 'package:flutter/material.dart';

import '../share_card_brand.dart';

/// Shared branded gradient frame used by all built-in share cards.
class BrandedShareCardShell extends StatelessWidget {
  const BrandedShareCardShell({
    super.key,
    required this.brand,
    required this.body,
    this.badgeText,
  });

  final ShareCardBrand brand;
  final Widget body;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: brand.gradientColors,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: brand.accentColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: brand.accentColor.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Icon(brand.icon, color: brand.accentColor, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        brand.appName,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (brand.tagline != null && brand.tagline!.isNotEmpty)
                        Text(
                          brand.tagline!,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.72),
                            fontSize: 11,
                          ),
                        ),
                    ],
                  ),
                ),
                if (badgeText != null && badgeText!.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: brand.accentColor.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      badgeText!,
                      style: TextStyle(
                        color: brand.accentColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            body,
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.play_arrow_rounded,
                    color: brand.accentColor,
                    size: 18,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      brand.footerCta,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Quiz / exam score challenge card (ideal for Quizbaaz, SpeakEasy).
class ScoreShareCard extends StatelessWidget {
  const ScoreShareCard({
    super.key,
    required this.brand,
    required this.scoreText,
    required this.quizTitle,
    this.challengeText = 'Can you beat my score?',
    this.badgeText = 'QUIZ SCORE',
    this.accuracyText,
  });

  final ShareCardBrand brand;
  final String scoreText;
  final String quizTitle;
  final String challengeText;
  final String badgeText;
  final String? accuracyText;

  @override
  Widget build(BuildContext context) {
    return BrandedShareCardShell(
      brand: brand,
      badgeText: badgeText,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            quizTitle,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 8,
            children: [
              Text(
                scoreText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              if (accuracyText != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: brand.accentColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    accuracyText!,
                    style: TextStyle(
                      // Card text sits on the themed surface; the accent chip
                      // supplies the only brand colour on this line.
                      color: Theme.of(context).colorScheme.surface,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            challengeText,
            style: TextStyle(
              color: brand.accentColor,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Job / exam alert card (ideal for Karmopath WhatsApp & Telegram sharing).
class JobAlertShareCard extends StatelessWidget {
  const JobAlertShareCard({
    super.key,
    required this.brand,
    required this.postTitle,
    required this.organization,
    required this.lastDateText,
    this.qualification,
    this.vacancies,
    this.badgeText = 'JOB ALERT',
  });

  final ShareCardBrand brand;
  final String postTitle;
  final String organization;
  final String lastDateText;
  final String? qualification;
  final String? vacancies;
  final String badgeText;

  @override
  Widget build(BuildContext context) {
    return BrandedShareCardShell(
      brand: brand,
      badgeText: badgeText,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            postTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            organization,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.78),
              fontSize: 13.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                if (vacancies != null && vacancies!.isNotEmpty)
                  _InfoRow(
                    icon: Icons.groups_rounded,
                    label: vacancies!,
                    color: Colors.white,
                  ),
                if (qualification != null && qualification!.isNotEmpty)
                  _InfoRow(
                    icon: Icons.school_rounded,
                    label: qualification!,
                    color: Colors.white,
                  ),
                _InfoRow(
                  icon: Icons.event_available_rounded,
                  label: lastDateText,
                  color: brand.accentColor,
                  bold: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Key-value financial / receipt / summary card (ideal for Khoroch Diary).
class SummaryShareCard extends StatelessWidget {
  const SummaryShareCard({
    super.key,
    required this.brand,
    required this.title,
    required this.headlineValue,
    required this.items,
    this.badgeText,
  });

  final ShareCardBrand brand;
  final String title;
  final String headlineValue;
  final Map<String, String> items;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    return BrandedShareCardShell(
      brand: brand,
      badgeText: badgeText,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            headlineValue,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
          if (items.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: items.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            entry.key,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.78),
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Text(
                          entry.value,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Streak / achievement milestone card (ideal for SpeakEasy, GrammarBondhu).
class StreakShareCard extends StatelessWidget {
  const StreakShareCard({
    super.key,
    required this.brand,
    required this.streakLabel,
    required this.subtitle,
    this.badgeText = 'STREAK',
  });

  final ShareCardBrand brand;
  final String streakLabel;
  final String subtitle;
  final String badgeText;

  @override
  Widget build(BuildContext context) {
    return BrandedShareCardShell(
      brand: brand,
      badgeText: badgeText,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.local_fire_department_rounded,
            color: brand.accentColor,
            size: 46,
          ),
          const SizedBox(height: 8),
          Text(
            streakLabel,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.82),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.color,
    this.bold = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12.5,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
