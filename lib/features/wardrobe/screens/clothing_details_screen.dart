import 'package:flutter/material.dart';

import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/styliq_colors.dart';
import '../../../core/widgets/styliq_widgets.dart';
import '../../home/screens/home_screen.dart' show StyliQBottomNav, StyliQTab;

/// Clothing Details — Figma node 2-6890.
/// Static mock data describing the displayed replacement photos; no live services.
class ClothingDetailsScreen extends StatelessWidget {
  const ClothingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Scaffold(
      backgroundColor: c.background,
      bottomNavigationBar: const StyliQBottomNav(active: StyliQTab.wardrobe),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: const _CircleBtn(icon: Icons.arrow_back),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.tr('Garment Detail', 'تفاصيل القطعة'),
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(fontSize: 20, color: c.textPrimary)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const LanguageToggle(compact: true),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.tr(
                        'Saved to favourites.',
                        'تم الحفظ في المفضلة.',
                      )),
                    ),
                  ),
                  child: const _CircleBtn(icon: Icons.favorite, filled: true),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(l10n.tr(
                        'Share link copied.',
                        'تم نسخ رابط المشاركة.',
                      )),
                    ),
                  ),
                  child: const _CircleBtn(icon: Icons.ios_share),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: c.chipBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome, size: 14, color: c.chipText),
                      const SizedBox(width: 6),
                      Text(
                        l10n.tr('ATELIER ARCHIVE', 'أرشيف الأتيليه'),
                        style: l10n.caps.copyWith(color: c.chipText),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Hero
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 340,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset('assets/images/wardrobe_coat.jpg',
                        fit: BoxFit.cover),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: _Chip(
                        dot: true,
                        text: l10n.tr('Pristine Condition', 'حالة ممتازة'),
                        margin: const EdgeInsets.all(12),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.bottomEnd,
                      child: _Chip(
                        icon: Icons.rotate_90_degrees_ccw,
                        text: l10n.tr('360° STUDIO', 'استوديو ٣٦٠°'),
                        margin: const EdgeInsets.all(12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text(
                  l10n.tr('OUTERWEAR', 'معاطف وسترات'),
                  style: l10n.caps.copyWith(color: c.accentStrong),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_awesome, size: 12, color: c.accentStrong),
                      const SizedBox(width: 4),
                      Text(
                        l10n.tr('Top 5% Worn', 'الأكثر ارتداءً ٥٪'),
                        style: l10n.style(AppTextStyles.label
                            .copyWith(fontSize: 11, color: c.accentStrong)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              l10n.tr('Olive Utility Jacket', 'جاكيت عملي زيتي'),
              style: l10n.style(
                  AppTextStyles.headlineSerif.copyWith(color: c.textPrimary)),
            ),
            const SizedBox(height: 4),
            Text(
              l10n.tr('Atelier Collection / Studio Line',
                  'مجموعة الأتيليه / خط الاستوديو'),
              style:
                  l10n.style(AppTextStyles.body.copyWith(color: c.textSecondary)),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.tr('Garment Specifications', 'مواصفات القطعة'),
                    overflow: TextOverflow.ellipsis,
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(fontSize: 19, color: c.textPrimary)),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  l10n.tr('Verified Specs', 'مواصفات موثّقة'),
                  style: l10n.style(AppTextStyles.label
                      .copyWith(fontSize: 11, color: c.accentStrong)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _SpecTile(
                    label: l10n.tr('COLOR', 'اللون'),
                    value: l10n.tr('Olive Green', 'أخضر زيتي'),
                    sub: l10n.tr('Warm Khaki Tone', 'درجة كاكي دافئة'),
                    dotColor: const Color(0xFF6B6248),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SpecTile(
                    label: l10n.tr('PATTERN', 'النقشة'),
                    value: l10n.tr('Solid', 'سادة'),
                    sub: l10n.tr('Matte Weave', 'نسيج مطفي'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: c.border),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: c.chipBg,
                    child:
                        Icon(Icons.texture, color: c.accentStrong, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.tr('COMPOSITION', 'التكوين'),
                          style: l10n.caps
                              .copyWith(fontSize: 10, color: c.accentStrong),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.tr('100% Cotton Twill', 'قطن تويل ١٠٠٪'),
                          style: l10n.style(AppTextStyles.headlineSerif
                              .copyWith(fontSize: 17, color: c.textPrimary)),
                        ),
                        Text(
                          l10n.tr('Heavyweight garment-dyed weave',
                              'نسيج ثقيل مصبوغ بعناية'),
                          style: l10n.style(AppTextStyles.body
                              .copyWith(fontSize: 12, color: c.textSecondary)),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.check_circle, color: c.accentStrong, size: 20),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _SpecTile(
                    icon: Icons.ac_unit,
                    label: l10n.tr('SEASONALITY', 'الموسمية'),
                    value: l10n.tr('Autumn / Winter', 'خريف / شتاء'),
                    sub: l10n.tr('Thermal Weight: Heavy', 'الوزن الحراري: ثقيل'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SpecTile(
                    label: l10n.tr('WEAR METRICS', 'معدل الارتداء'),
                    value: l10n.tr('14 Outfits', '١٤ إطلالة'),
                    sub: l10n.tr('Logged Oct 2024', 'مسجلة أكتوبر ٢٠٢٤'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  l10n.tr('STYLE ARCHETYPE', 'الطابع الأسلوبي'),
                  style: l10n.caps.copyWith(color: c.accentStrong),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    l10n.tr('Minimal Classic & Utility Tailoring',
                        'كلاسيكي بسيط وتفصيل عملي'),
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(fontSize: 20, color: c.textPrimary)),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: c.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: c.border),
                  ),
                  child: Text(
                    l10n.tr('Capsule\nStaple', 'قطعة\nأساسية'),
                    textAlign: TextAlign.center,
                    style: l10n.style(AppTextStyles.label
                        .copyWith(fontSize: 11, color: c.textPrimary)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.dry_cleaning,
                          size: 16, color: c.accentStrong),
                      const SizedBox(width: 6),
                      Text(
                        l10n.tr('GARMENT CARE & NOTES', 'العناية بالقطعة والملاحظات'),
                        style: l10n.caps.copyWith(color: c.accentStrong),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.tr(
                      'Machine wash cold, hang dry. Pairs effortlessly with ivory cotton tees and straight-leg denim. Steam lightly between seasonal wears.',
                      'غسيل آلي بارد وتجفيف معلقاً. يتناغم بسهولة مع تيشيرت قطني عاجي وبنطال دنيم مستقيم.',
                    ),
                    style: l10n.style(AppTextStyles.body.copyWith(
                        fontSize: 13, color: c.textSecondary, height: 1.45)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.dry_cleaning, size: 16, color: c.textPrimary),
                const SizedBox(width: 6),
                Text(
                  l10n.tr('Styling Synergy', 'تناغم التنسيق'),
                  style: l10n.style(AppTextStyles.headlineSerif
                      .copyWith(fontSize: 19, color: c.textPrimary)),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: c.chipBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    l10n.tr('2 Outfits Created', 'تم إنشاء إطلالتين'),
                    style: l10n.style(AppTextStyles.label
                        .copyWith(fontSize: 11, color: c.chipText)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _SynergyCard(
                    asset: 'assets/images/wardrobe_blouse.jpg',
                    slot: l10n.tr('Base Layer', 'الطبقة الأساسية'),
                    name: l10n.tr('Ivory Cotton Tee', 'تيشيرت قطني عاجي'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _SynergyCard(
                    asset: 'assets/images/wardrobe_pants.jpg',
                    slot: l10n.tr('Tailored Layer', 'الطبقة المفصلة'),
                    name: l10n.tr('Navy Tailored Blazer', 'بليزر كحلي مفصل'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: c.accentStrong,
                  foregroundColor: c.onAccent,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26)),
                ),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.tr(
                      'Edit garment — demo only.',
                      'تعديل القطعة — للعرض التجريبي فقط.',
                    )),
                  ),
                ),
                icon: Icon(Icons.edit_note, color: c.onAccent),
                label: Text(
                  l10n.tr('Edit Garment Details', 'تعديل تفاصيل القطعة'),
                  style: l10n.style(
                      AppTextStyles.button.copyWith(color: c.onAccent)),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  const _CircleBtn({required this.icon, this.filled = false});
  final IconData icon;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final c = StyliQColors.of(context);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? c.accentStrong : c.card,
        border: Border.all(color: filled ? c.accentStrong : c.border),
      ),
      child: Icon(
        icon,
        size: 18,
        color: filled ? c.onAccent : c.textPrimary,
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.text,
    this.icon,
    this.dot = false,
    this.margin = EdgeInsets.zero,
  });
  final String text;
  final IconData? icon;
  final bool dot;
  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      margin: margin,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: c.card.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Icon(Icons.circle, size: 7, color: c.accentStrong),
            const SizedBox(width: 5),
          ],
          if (icon != null) ...[
            Icon(icon, size: 13, color: c.textPrimary),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: l10n.style(AppTextStyles.label
                .copyWith(fontSize: 11, color: c.textPrimary)),
          ),
        ],
      ),
    );
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile({
    required this.label,
    required this.value,
    required this.sub,
    this.dotColor,
    this.icon,
  });
  final String label;
  final String value;
  final String sub;
  final Color? dotColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 12, color: c.accentStrong),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  label,
                  style: l10n.caps
                      .copyWith(fontSize: 10, color: c.accentStrong),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (dotColor != null) ...[
                const Spacer(),
                Icon(Icons.circle, size: 12, color: dotColor),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: l10n.style(AppTextStyles.headlineSerif
                .copyWith(fontSize: 17, color: c.textPrimary)),
          ),
          const SizedBox(height: 2),
          Text(
            sub,
            style: l10n.style(AppTextStyles.body
                .copyWith(fontSize: 11, color: c.textSecondary)),
          ),
        ],
      ),
    );
  }
}

class _SynergyCard extends StatelessWidget {
  const _SynergyCard({
    required this.asset,
    required this.slot,
    required this.name,
  });
  final String asset;
  final String slot;
  final String name;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: c.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 140,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(asset, fit: BoxFit.cover),
                Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: c.card.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      slot,
                      style: l10n.style(AppTextStyles.label
                          .copyWith(fontSize: 10, color: c.textPrimary)),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text(
              name,
              style: l10n.style(AppTextStyles.headlineSerif
                  .copyWith(fontSize: 15, color: c.textPrimary)),
            ),
          ),
        ],
      ),
    );
  }
}
