import 'package:flutter/material.dart';
import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/styliq_colors.dart';
import '../../../core/widgets/styliq_widgets.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: ChipPill(label: l10n.tr('HAUTE AI ATELIER', 'أتيليه الذكاء الرفيع'))),
                const LanguageToggle(compact: true),
              ],
            ),
            const SizedBox(height: 36),
            const Center(child: MonogramEmblem(diameter: 84, withSparkle: true)),
            const SizedBox(height: 28),
            Text('StyliQ', textAlign: TextAlign.center,
                style: AppTextStyles.displayLarge.copyWith(
                    fontSize: 40, fontWeight: FontWeight.w700, color: c.textPrimary)),
            const SizedBox(height: 4),
            Text(
              l10n.tr('INTELLIGENCE COUTURE', 'أناقة ذكية مُصمَّمة لك'),
              textAlign: TextAlign.center,
              style: l10n.style(TextStyle(
                fontFamily: AppTextStyles.sans, fontSize: 11, letterSpacing: 4,
                color: c.accentStrong, fontWeight: FontWeight.w600,
              )),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.tr('"Your Style. Your Rules."', '«أسلوبكِ. قواعدكِ.»'),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.headlineSerif.copyWith(
                  fontStyle: FontStyle.italic, fontWeight: FontWeight.w500,
                  color: c.textPrimary)),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.tr(
                'Curating timeless elegance calibrated uniquely to your silhouette, lifestyle, and aesthetic intuition.',
                'تنسيق أناقة خالدة مُعايرة بدقة لتناسب قوامك ونمط حياتك وحدسك الجمالي.',
              ),
              textAlign: TextAlign.center,
              style: l10n.style(AppTextStyles.body.copyWith(color: c.textSecondary)),
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: _SplashCard(
                    asset: 'assets/images/splash_cashmere.jpg',
                    tag: l10n.tr('CAPSULE AI', 'كبسولة ذكية'),
                    title: l10n.tr('Edition 01', 'الإصدار ٠١'),
                    subtitle: l10n.tr('Nordic Cashmere', 'كشمير نورديك'),
                  ),
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: _SplashCard(
                    asset: 'assets/images/splash_silk.jpg',
                    tag: l10n.tr('CHROMA MOOD', 'تناغم الألوان'),
                    title: l10n.tr('Atelier Match', 'تطابق الأتيليه'),
                    subtitle: l10n.tr('Champagne Silk', 'حرير شامبين'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            Row(children: [
              Icon(Icons.circle, size: 6, color: c.accentStrong),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.tr('Synchronizing Style Vault',
                      'جارٍ مزامنة خزانة الأناقة'),
                  style: l10n.style(
                      AppTextStyles.body.copyWith(color: c.textSecondary)),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text('92%',
                  style: AppTextStyles.label.copyWith(color: c.accentStrong)),
            ]),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: 0.92, minHeight: 5,
                backgroundColor: c.border,
                valueColor: AlwaysStoppedAnimation(c.accentStrong),
              ),
            ),
            const SizedBox(height: 24),
            PillButton(
              label: l10n.tr('Explore The Atelier', 'استكشف الأتيليه'),
              showArrow: true,
              onPressed: () => Navigator.of(context).pushReplacementNamed('/welcome'),
            ),
            const SizedBox(height: 18),
            Text(
              l10n.tr('Crafted with precision for mindful wardrobes.',
                  'صُمِّم بدقة لخزانة ملابس واعية.'),
              textAlign: TextAlign.center,
              style: l10n.style(TextStyle(
                  fontFamily: AppTextStyles.sans,
                  fontSize: 12, color: c.textSecondary)),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SplashCard extends StatelessWidget {
  const _SplashCard(
      {required this.asset, required this.tag, required this.title, required this.subtitle});
  final String asset, tag, title, subtitle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Column(children: [
      Stack(children: [
        ArchImage(asset: asset, width: 132, height: 150),
        PositionedDirectional(
          start: 8, bottom: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: c.accentStrong, borderRadius: BorderRadius.circular(12)),
            child: Text(tag,
                style: l10n.caps.copyWith(color: c.onAccent, fontSize: 8)),
          ),
        ),
      ]),
      const SizedBox(height: 8),
      Text(title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: l10n.caps.copyWith(color: c.textSecondary, fontSize: 9)),
      Text(subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: l10n.style(AppTextStyles.headlineSerif.copyWith(
              fontSize: 16, color: c.textPrimary))),
    ]);
  }
}
