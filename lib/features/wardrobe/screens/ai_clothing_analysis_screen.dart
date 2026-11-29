import 'package:flutter/material.dart';

import '../../../core/locale/app_strings.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/styliq_colors.dart';
import '../../../core/widgets/styliq_widgets.dart';

/// AI Clothing Analysis — Figma node 2-7452.
/// Static mock of the analysis state; values describe the displayed replacement
/// photo (white cotton tee). Clearly labeled demo simulation, no live AI.
class AiClothingAnalysisScreen extends StatelessWidget {
  const AiClothingAnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 8),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: c.card,
                      border: Border.all(color: c.border),
                    ),
                    child: Icon(Icons.arrow_back,
                        size: 18, color: c.textPrimary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.tr('AI Analysis', 'تحليل الذكاء'),
                    overflow: TextOverflow.ellipsis,
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(fontSize: 21, color: c.textPrimary)),
                  ),
                ),
                const SizedBox(width: 8),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: c.card,
                      border: Border.all(color: c.border),
                    ),
                    child: Icon(Icons.close, size: 16, color: c.textPrimary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.circle, size: 7, color: c.accentStrong),
                const SizedBox(width: 5),
                Text(
                  l10n.tr('AI VISION ATELIER', 'رؤية أتيليه الذكاء'),
                  style: l10n.caps.copyWith(color: c.accentStrong),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Scan image
            ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 300,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset('assets/images/wardrobe_blouse.jpg',
                        fit: BoxFit.cover),
                    // scan crosshair
                    Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: c.white.withValues(alpha: 0.9),
                            width: 1.4,
                          ),
                          color: Colors.black.withValues(alpha: 0.18),
                        ),
                        child: Icon(Icons.auto_awesome,
                            size: 20, color: c.white),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.topStart,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _ScanTag(lines: [
                              l10n.tr('FABRIC_DETECT:', 'كشف_القماش:'),
                              '99.2%',
                            ]),
                            const SizedBox(width: 8),
                            _ScanTag(lines: [
                              l10n.tr('COLOR_CHROMA:', 'درجة_اللون:'),
                              l10n.tr('EXACT', 'دقيق'),
                            ]),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.bottomStart,
                      child: Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: c.accentStrong,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, size: 6, color: c.onAccent),
                            const SizedBox(width: 5),
                            Text(
                              'WEAVE_SCAN // ISO-940',
                              style: AppTextStyles.caps
                                  .copyWith(fontSize: 9.5, color: c.onAccent),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional.bottomEnd,
                      child: Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: c.card.withValues(alpha: 0.92),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          '3000 DPI',
                          style: AppTextStyles.label
                              .copyWith(fontSize: 11, color: c.textPrimary),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Analyzing card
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
                      Icon(Icons.blur_circular,
                          size: 16, color: c.accentStrong),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          l10n.tr('StyliQ is analyzing your clothing...',
                              'يقوم StyliQ بتحليل قطعتك...'),
                          style: l10n.style(AppTextStyles.headlineSerif.copyWith(
                              fontSize: 15.5, color: c.textPrimary)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Text(
                        '78%',
                        style: AppTextStyles.headlineSerif
                            .copyWith(fontSize: 15.5, color: c.textPrimary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.78,
                      minHeight: 6,
                      backgroundColor: c.border,
                      valueColor: AlwaysStoppedAnimation(c.accentStrong),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.auto_awesome,
                          size: 13, color: c.accentStrong),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l10n.tr(
                            'Deconstructing weave, color harmony & capsule synergy',
                            'تحليل النسيج وتناغم الألوان وتوافق الكبسولة',
                          ),
                          style: l10n.style(AppTextStyles.body.copyWith(
                              fontSize: 12, color: c.textSecondary)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.tr('Demo simulation - no live AI connected',
                        'محاكاة تجريبية - لا يوجد اتصال حي بالذكاء الاصطناعي'),
                    style: l10n.style(AppTextStyles.label
                        .copyWith(fontSize: 10.5, color: c.textSecondary)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.tr('REAL-TIME AI DETECTION STREAM',
                        'بث الاكتشاف الذكي المباشر'),
                    style: l10n.caps
                        .copyWith(fontSize: 10.5, color: c.accentStrong),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: c.chipBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    l10n.tr('8 Properties\nSynthesized', '٨ خصائص\nتم استخراجها'),
                    textAlign: TextAlign.center,
                    style: l10n.style(AppTextStyles.label.copyWith(
                        fontSize: 10, color: c.chipText, height: 1.2)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            _PropertyRow(
              icon: Icons.checkroom,
              label: l10n.tr('Category', 'الفئة'),
              value: l10n.tr('Tops → Cotton Tee', 'علوي ← تيشيرت قطني'),
              confirmed: true,
            ),
            _PropertyRow(
              icon: Icons.circle,
              label: l10n.tr('Main Color', 'اللون الرئيسي'),
              value: l10n.tr('Ivory White (#F7F4EB)', 'أبيض عاجي (#F7F4EB)'),
              confirmed: true,
            ),
            _PropertyRow(
              icon: Icons.brush_outlined,
              label: l10n.tr('Secondary Color', 'اللون الثانوي'),
              value: l10n.tr('Neutral Studio Backdrop', 'خلفية استوديو محايدة'),
              confirmed: true,
            ),
            _PropertyRow(
              icon: Icons.texture,
              label: l10n.tr('Pattern', 'النقشة'),
              value: l10n.tr('Solid Knit', 'حياكة سادة'),
              confirmed: true,
            ),
            _PropertyRow(
              icon: Icons.settings_suggest_outlined,
              label: l10n.tr('Material', 'الخامة'),
              value: l10n.tr('100% Organic Cotton', 'قطن عضوي ١٠٠٪'),
              confirmed: false,
            ),
            _PropertyRow(
              icon: Icons.home_outlined,
              label: l10n.tr('Style Vibe', 'الطابع الأسلوبي'),
              value: l10n.tr('Clean Minimalist / Casual', 'بسيط نظيف / كاجوال'),
              confirmed: false,
            ),
            _PropertyRow(
              icon: Icons.wb_sunny_outlined,
              label: l10n.tr('Seasonality', 'الموسمية'),
              value: l10n.tr('All-Season Essential', 'أساسي لكل المواسم'),
              confirmed: false,
            ),
            _PropertyRow(
              icon: Icons.calendar_month_outlined,
              label: l10n.tr('Occasions', 'المناسبات'),
              value: l10n.tr('Weekend Casual, Everyday', 'كاجوال يومي، نهاية الأسبوع'),
              confirmed: false,
              showDivider: false,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 50,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  backgroundColor: c.surface,
                  side: BorderSide(color: c.border),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                onPressed: () => Navigator.of(context).maybePop(),
                icon: Icon(Icons.cancel_outlined,
                    size: 16, color: c.textPrimary),
                label: Text(
                  l10n.tr('Cancel Analysis', 'إلغاء التحليل'),
                  style: l10n.style(AppTextStyles.button
                      .copyWith(color: c.textPrimary, fontSize: 13.5)),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                l10n.tr(
                  'Encrypted wardrobe telemetry • Private vault preservation',
                  'بيانات خزانة مشفرة • حفظ آمن في الخزنة الخاصة',
                ),
                style: l10n.style(AppTextStyles.label
                    .copyWith(fontSize: 10.5, color: c.textSecondary)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _ScanTag extends StatelessWidget {
  const _ScanTag({required this.lines});
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: c.card.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final l in lines)
            Text(
              l,
              style: l10n.caps.copyWith(fontSize: 8.5, color: c.textPrimary),
            ),
        ],
      ),
    );
  }
}

class _PropertyRow extends StatelessWidget {
  const _PropertyRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.confirmed,
    this.showDivider = true,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool confirmed;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: c.surface,
                child: Icon(icon, size: 15, color: c.accentStrong),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: l10n.style(AppTextStyles.body
                          .copyWith(fontSize: 11, color: c.textSecondary)),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      value,
                      style: l10n.style(AppTextStyles.bodyStrong
                          .copyWith(fontSize: 14.5, color: c.textPrimary)),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: confirmed ? c.card : c.chipBg,
                  borderRadius: BorderRadius.circular(12),
                  border: confirmed ? Border.all(color: c.border) : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      confirmed ? Icons.check_circle : Icons.auto_awesome,
                      size: 11,
                      color: c.accentStrong,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      confirmed
                          ? l10n.tr('Confirmed', 'مؤكّد')
                          : l10n.tr('Identified', 'محدّد'),
                      style: l10n.style(AppTextStyles.label
                          .copyWith(fontSize: 10, color: c.chipText)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (showDivider) Divider(height: 1, color: c.border),
      ],
    );
  }
}
