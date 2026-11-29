import 'package:flutter/material.dart';
import 'package:styliq/core/locale/app_strings.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/theme/styliq_colors.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/home/screens/home_screen.dart';
import 'package:styliq/features/stylist/screens/ai_stylist_screen.dart';
import 'package:styliq/features/wardrobe/screens/my_wardrobe_screen.dart';

class EmptyFavoritesScreen extends StatelessWidget {
  const EmptyFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Scaffold(
      backgroundColor: c.background,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.saved),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                const BackCircle(icon: Icons.close),
                Expanded(
                  child: Center(
                    child: Text(
                      l10n.tr('Saved', 'المحفوظات'),
                      style: l10n.style(AppTextStyles.bodyStrong
                          .copyWith(color: c.textPrimary)),
                    ),
                  ),
                ),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
                const AvatarButton(radius: 16),
              ],
            ),
            const SizedBox(height: 18),
            Row(children: [
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                  decoration: BoxDecoration(
                    color: c.card,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: c.border),
                  ),
                  child: Row(children: [
                    Icon(Icons.search, size: 18, color: c.iconSecondary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.tr('Search saved archives or silhouettes…',
                            'ابحث في المحفوظات أو القصّات…'),
                        style: l10n.style(AppTextStyles.body.copyWith(
                            fontSize: 12, color: c.textSecondary)),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ]),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: c.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: c.border),
                ),
                child: Icon(Icons.tune, size: 18, color: c.iconPrimary),
              ),
            ]),
            const SizedBox(height: 24),
            const Align(
              alignment: AlignmentDirectional.centerEnd,
              child: BackCircle(dark: true),
            ),
            const SizedBox(height: 10),
            Center(
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: c.surface,
                  border: Border.all(color: c.border),
                ),
                child: Center(
                  child: Icon(Icons.dry_cleaning,
                      size: 44, color: c.accentStrong),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Center(
              child: ChipPill(
                label: l10n.tr('NO SAVED FORMULAS YET', 'لا توجد إطلالات محفوظة بعد'),
                icon: Icons.hourglass_empty,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.tr('Your Lookbook Awaits Curation',
                  'دليل إطلالاتك بانتظار التنسيق'),
              style: l10n.style(
                  AppTextStyles.displayMedium.copyWith(color: c.textPrimary)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              l10n.tr(
                'You have not archived any outfit formulas yet. Explore daily suggestions in AI Stylist or pair pieces from your digital wardrobe to craft your signature capsule.',
                'لم تحفظ أي تنسيقات إطلالات بعد. استكشف الاقتراحات اليومية في المنسّق الذكي أو نسّق قطعاً من خزانتك الرقمية لصنع كبسولتك الخاصة.',
              ),
              style: l10n
                  .style(AppTextStyles.body.copyWith(color: c.textSecondary)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            PillButton(
              label: l10n.tr('Generate First Outfit with AI',
                  'أنشئ أول إطلالة بالذكاء الاصطناعي'),
              leading:
                  Icon(Icons.auto_awesome, size: 18, color: c.onAccent),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AiStylistScreen()),
                );
              },
            ),
            const SizedBox(height: 12),
            PillButton(
              label: l10n.tr(
                  'Browse Curated Capsules', 'تصفّح الكبسولات المختارة'),
              variant: PillVariant.white,
              leading: Icon(Icons.menu_book_outlined,
                  size: 18, color: c.textPrimary),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const MyWardrobeScreen()),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(
                child: Text(
                  l10n.tr('TRENDING ATELIER PAIRINGS',
                      'تنسيقات الأتيليه الرائجة'),
                  overflow: TextOverflow.ellipsis,
                  style: l10n.caps.copyWith(color: c.accentStrong),
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.bolt, size: 13, color: c.accentStrong),
              const SizedBox(width: 4),
              Text(
                l10n.tr('Live Curation', 'تنسيق حي'),
                style: l10n.caps.copyWith(fontSize: 10, color: c.accentStrong),
              ),
            ]),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MyWardrobeScreen()),
              ),
              child: _PairingRow(
                icon: Icons.checkroom,
                title: l10n.tr('Cashmere & Pleated', 'كشمير وبنطال بكسرات'),
                sub: l10n.tr('Equestrian Neutral • Autumn',
                    'درجات محايدة فاخرة • خريف'),
                tag: l10n.tr('98% Match', '٩٨٪ تطابق'),
              ),
            ),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const MyWardrobeScreen()),
              ),
              child: _PairingRow(
                icon: Icons.dry_cleaning,
                title: l10n.tr('Tailored Trench & Loafers',
                    'ترينش مفصّل وحذاء لوفرز'),
                sub: l10n.tr('Milanese Minimalism • Smart Casual',
                    'بساطة ميلانو • سمارت كاجوال'),
                tag: l10n.tr('Trending', 'رائج'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PairingRow extends StatelessWidget {
  const _PairingRow({
    required this.icon,
    required this.title,
    required this.sub,
    required this.tag,
  });
  final IconData icon;
  final String title;
  final String sub;
  final String tag;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c.border),
      ),
      child: Row(children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: c.surface, shape: BoxShape.circle),
          child: Icon(icon, size: 19, color: c.accentStrong),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: l10n.style(
                    AppTextStyles.bodyStrong.copyWith(color: c.textPrimary)),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                sub,
                style: l10n.style(AppTextStyles.body
                    .copyWith(fontSize: 11, color: c.textSecondary)),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: c.chipBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            tag,
            style: l10n.caps.copyWith(fontSize: 9, color: c.chipText),
          ),
        ),
        const SizedBox(width: 4),
        Icon(Icons.arrow_forward_ios, size: 14, color: c.iconSecondary),
      ]),
    );
  }
}
