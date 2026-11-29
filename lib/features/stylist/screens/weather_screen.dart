import 'package:flutter/material.dart';
import 'package:styliq/core/locale/app_strings.dart';
import 'package:styliq/core/theme/app_text_styles.dart';
import 'package:styliq/core/theme/styliq_colors.dart';
import 'package:styliq/core/widgets/styliq_widgets.dart';
import 'package:styliq/features/stylist/screens/ai_stylist_screen.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  bool _atmosphericFilter = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Scaffold(
      backgroundColor: c.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Row(
              children: [
                const BackCircle(),
                Expanded(
                  child: Center(
                    child: Text(
                      l10n.tr('Weather', 'الطقس'),
                      style: l10n.style(AppTextStyles.bodyStrong
                          .copyWith(color: c.textPrimary)),
                    ),
                  ),
                ),
                const LanguageToggle(compact: true),
                const SizedBox(width: 8),
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: c.surface,
                    border: Border.all(color: c.border),
                  ),
                  child: Icon(Icons.phone_iphone,
                      size: 18, color: c.iconPrimary),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(
                child: Text(
                  l10n.tr('STEP 3 OF 4 • CLIMATE CONTEXT',
                      'الخطوة ٣ من ٤ • سياق الطقس'),
                  overflow: TextOverflow.ellipsis,
                  style: l10n.caps.copyWith(fontSize: 9, color: c.accentStrong),
                ),
              ),
              const SizedBox(width: 8),
              ChipPill(
                label: l10n.tr('Live Telemetry', 'بيانات حية'),
                icon: Icons.sensors,
              ),
            ]),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.card,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: c.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.near_me_outlined,
                        size: 12, color: c.accentStrong),
                    const SizedBox(width: 6),
                    Text(
                      l10n.tr('CURRENT LOCATION', 'الموقع الحالي'),
                      style: l10n.caps
                          .copyWith(fontSize: 9, color: c.accentStrong),
                    ),
                    const Spacer(),
                    Icon(Icons.refresh, size: 15, color: c.accentStrong),
                  ]),
                  const SizedBox(height: 6),
                  Text(
                    l10n.tr('Paris, 8th Arrondissement',
                        'باريس، الدائرة الثامنة'),
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(color: c.textPrimary)),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '18°C',
                              style: AppTextStyles.displayLarge.copyWith(
                                  fontSize: 44, color: c.textPrimary),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.tr('Feels like 17°C • Mild Autumn Drift',
                                  'المحسوسة ١٧°م • أجواء خريفية لطيفة'),
                              style: l10n.style(AppTextStyles.body.copyWith(
                                  fontSize: 11, color: c.textSecondary)),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 9),
                        decoration: BoxDecoration(
                          color: c.surface,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(children: [
                          Icon(Icons.cloud_outlined,
                              size: 20, color: c.accentStrong),
                          const SizedBox(height: 3),
                          Text(
                            l10n.tr('Partly Cloudy', 'غائم جزئياً'),
                            style: l10n.caps
                                .copyWith(fontSize: 8, color: c.accentStrong),
                          ),
                        ]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    Expanded(
                      child: _metric(
                        c,
                        l10n,
                        Icons.umbrella_outlined,
                        l10n.tr('RAIN RISK', 'احتمال المطر'),
                        l10n.tr('15% • Negligible', '١٥٪ • ضعيف'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _metric(
                        c,
                        l10n,
                        Icons.air,
                        l10n.tr('AIR CURRENT', 'سرعة الرياح'),
                        l10n.tr('12 km/h WN', '١٢ كم/س شمال غرب'),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    Expanded(
                      child: Text(
                        l10n.tr('Humidity: 58% • Air Quality: Pristine',
                            'الرطوبة: ٥٨٪ • جودة الهواء: نقية'),
                        style: l10n.style(AppTextStyles.body.copyWith(
                            fontSize: 11, color: c.textSecondary)),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.tr(
                            'Location services — connect geolocator to enable.',
                            'خدمات الموقع — اربط geolocator للتفعيل.',
                          )),
                        ),
                      ),
                      child: Text(
                        l10n.tr('Change Location ›', 'تغيير الموقع ‹'),
                        style: l10n.style(AppTextStyles.label.copyWith(
                            fontSize: 11, color: c.accentStrong)),
                      ),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: c.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.auto_awesome,
                        size: 12, color: c.accentStrong),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        l10n.tr('ATELIER LAYERING MATRIX',
                            'مصفوفة الطبقات الذكية'),
                        overflow: TextOverflow.ellipsis,
                        style: l10n.caps
                            .copyWith(fontSize: 9, color: c.accentStrong),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: c.chipBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        l10n.tr('BALANCED THERMAL', 'توازن حراري'),
                        style: l10n.caps
                            .copyWith(fontSize: 8, color: c.chipText),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  Text(
                    l10n.tr(
                      'Mid-weight Wool Coat + Silk Base Layer + Structured Trousers',
                      'معطف صوف متوسط + طبقة حرير أساسية + بنطال محدد القصة',
                    ),
                    style: l10n.style(AppTextStyles.headlineSerif
                        .copyWith(color: c.textPrimary)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.tr(
                      'No heavy water resistance required for diurnal movement. Evening temperates gently settle towards 12°C in the 8th Arrondissement — a tailored double-faced cashmere or camel overcoat provides optimal thermal poise.',
                      'لا حاجة لحماية ثقيلة من المطر نهاراً. تنخفض الحرارة مساءً إلى ١٢°م — معطف كشمير أو صوف جملي مزدوج الوجه يمنحك دفئاً مثالياً وأناقة متزنة.',
                    ),
                    style: l10n.style(
                        AppTextStyles.body.copyWith(color: c.textSecondary)),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: c.card,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(children: [
                      const ArchImage(
                        asset: 'assets/images/wardrobe_coat.jpg',
                        width: 46,
                        height: 56,
                        circular: true,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.tr('FABRIC STRATEGY', 'استراتيجية الخامات'),
                              style: l10n.caps.copyWith(
                                  fontSize: 8, color: c.accentStrong),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.tr('Breathable Insulation',
                                  'عزل حراري مسامي'),
                              style: l10n.style(AppTextStyles.bodyStrong
                                  .copyWith(color: c.textPrimary)),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.tr(
                                'Prioritizing natural fibers for micro-climate regulation indoors and out.',
                                'إعطاء الأولوية للألياف الطبيعية لتنظيم الحرارة داخلياً وخارجياً.',
                              ),
                              style: l10n.style(AppTextStyles.body.copyWith(
                                  fontSize: 11, color: c.textSecondary)),
                            ),
                          ],
                        ),
                      ),
                    ]),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(children: [
              Text(
                l10n.tr('Curation Requirements', 'متطلبات التنسيق'),
                style: l10n.style(AppTextStyles.bodyStrong
                    .copyWith(fontSize: 16, color: c.textPrimary)),
              ),
              const Spacer(),
              Text(
                l10n.tr('3 Adaptive Layers', '٣ طبقات متكيفة'),
                style:
                    l10n.caps.copyWith(fontSize: 9, color: c.textSecondary),
              ),
            ]),
            const SizedBox(height: 10),
            _ReqRow(
              icon: Icons.checkroom,
              title: l10n.tr('Outer Shell', 'الطبقة الخارجية'),
              badge: l10n.tr('CRUCIAL', 'أساسي'),
              sub: l10n.tr('Tailored Overcoat or Wool Trench',
                  'معطف مفصّل أو ترينش صوف'),
            ),
            const SizedBox(height: 8),
            _ReqRow(
              icon: Icons.dry_cleaning,
              title: l10n.tr('Base & Core', 'الطبقة الأساسية'),
              badge: l10n.tr('THERMAL OPT', 'مثالي حرارياً'),
              sub: l10n.tr('Silk Blouse or Light Cashmere Knit',
                  'بلوزة حرير أو تريكو كشمير خفيف'),
            ),
            const SizedBox(height: 8),
            _ReqRow(
              icon: Icons.hiking,
              title: l10n.tr('Footwear', 'الأحذية'),
              badge: l10n.tr('DRY PAVEMENT', 'أرضية جافة'),
              sub: l10n.tr('Burnished Loafers or Ankle Leather Boots',
                  'حذاء لوفرز أو بوت جلد قصير'),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: c.card,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: c.border),
              ),
              child: Row(children: [
                Expanded(
                  child: Text(
                    l10n.tr('Apply Atmospheric Filter',
                        'تطبيق فلتر الطقس التلقائي'),
                    style: l10n.style(
                        AppTextStyles.bodyStrong.copyWith(color: c.textPrimary)),
                  ),
                ),
                Switch(
                  value: _atmosphericFilter,
                  onChanged: (v) => setState(() => _atmosphericFilter = v),
                ),
              ]),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: c.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.format_quote, size: 18, color: c.accentStrong),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.tr('Stylist Note', 'ملاحظة المنسّق'),
                          style: l10n.style(AppTextStyles.bodyStrong
                              .copyWith(color: c.textPrimary)),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.tr(
                            'Evening settles towards 12°C; the double-faced camel overcoat preserves line and warmth without bulk.',
                            'تنخفض الحرارة مساءً إلى ١٢°م؛ المعطف الجملي يحفظ أناقة القصة والدفء دون ثقل.',
                          ),
                          style: l10n.style(AppTextStyles.body.copyWith(
                              fontSize: 12, color: c.textSecondary)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            PillButton(
              label: l10n.tr('Apply Weather & Select Items',
                  'تطبيق الطقس واختيار القطع'),
              showArrow: true,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AiStylistScreen()),
                );
              },
            ),
            const SizedBox(height: 14),
            Center(
              child: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AiStylistScreen()),
                ),
                child: Text(
                  l10n.tr('Skip Weather Constraint', 'تخطي قيد الطقس'),
                  style: l10n.style(AppTextStyles.link.copyWith(
                    decoration: TextDecoration.none,
                    color: c.textSecondary,
                  )),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metric(
    StyliQColors c,
    AppL10n l10n,
    IconData icon,
    String label,
    String value,
  ) =>
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: c.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(icon, size: 13, color: c.accentStrong),
              const SizedBox(width: 5),
              Text(
                label,
                style: l10n.caps.copyWith(fontSize: 8, color: c.accentStrong),
              ),
            ]),
            const SizedBox(height: 5),
            Text(
              value,
              style: l10n.style(AppTextStyles.bodyStrong
                  .copyWith(fontSize: 13, color: c.textPrimary)),
            ),
          ],
        ),
      );
}

class _ReqRow extends StatelessWidget {
  const _ReqRow({
    required this.icon,
    required this.title,
    required this.badge,
    required this.sub,
  });
  final IconData icon;
  final String title;
  final String badge;
  final String sub;
  @override
  Widget build(BuildContext context) {
    final l10n = AppL10n.of(context);
    final c    = StyliQColors.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: c.border),
      ),
      child: Row(children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: c.surface, shape: BoxShape.circle),
          child: Icon(icon, size: 17, color: c.accentStrong),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Flexible(
                  child: Text(
                    title,
                    style: l10n.style(AppTextStyles.bodyStrong
                        .copyWith(fontSize: 13, color: c.textPrimary)),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: c.chipBg,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    badge,
                    style: l10n.caps.copyWith(fontSize: 8, color: c.chipText),
                  ),
                ),
              ]),
              const SizedBox(height: 2),
              Text(
                sub,
                style: l10n.style(AppTextStyles.body
                    .copyWith(fontSize: 11, color: c.textSecondary)),
              ),
            ],
          ),
        ),
        Icon(Icons.check_circle, size: 18, color: c.accentStrong),
      ]),
    );
  }
}
