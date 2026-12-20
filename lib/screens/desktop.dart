import 'package:flutter/material.dart';
import '../theme.dart';
import '../data.dart';
import '../widgets.dart';

class DesktopDashboard extends StatefulWidget {
  const DesktopDashboard({super.key});
  @override
  State<DesktopDashboard> createState() => _DesktopDashboardState();
}

class _DesktopDashboardState extends State<DesktopDashboard> {
  int sel = 0;
  static const side = [
    Feature('داشبورد', Icons.dashboard_rounded),
    Feature('فروش', Icons.home_work_rounded),
    Feature('اجاره', Icons.vpn_key_rounded),
    Feature('متقاضیان', Icons.groups_rounded),
    Feature('آگهی‌ها', Icons.campaign_rounded),
    Feature('فایل‌ها', Icons.description_rounded),
    Feature('ثبت فایل جدید', Icons.note_add_rounded),
    Feature('قراردادها', Icons.assignment_rounded),
    Feature('بایگانی', Icons.inventory_2_rounded),
    Feature('حسابداری', Icons.calculate_rounded),
    Feature('گزارشات', Icons.bar_chart_rounded),
    Feature('پیگیری و یادآوری', Icons.alarm_rounded),
    Feature('تقویم', Icons.event_rounded),
    Feature('تنظیمات', Icons.settings_rounded),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Row(children: [
          _sidebar(),
          Expanded(
            child: Column(children: [
              _topbar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: _content(),
                ),
              ),
              _footer(),
            ]),
          ),
        ]),
      );

  Widget _sidebar() => Container(
        width: 230,
        decoration: BoxDecoration(
            color: const Color(0xFF0B0A09),
            border: Border(left: BorderSide(color: C.border(.3)))),
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              ShaderMask(
                  shaderCallback: (r) => goldGradient.createShader(r),
                  child: const Icon(Icons.home_work_rounded,
                      size: 34, color: Colors.white)),
              const SizedBox(width: 8),
              const GoldText('یارمارکت', size: 22),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(children: [
              Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, gradient: goldGradient),
                  child: const Icon(Icons.person_rounded,
                      color: Colors.black, size: 20)),
              const SizedBox(width: 10),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('مهرشاد',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                Text('مدیر کل', style: TextStyle(fontSize: 10, color: C.sub)),
              ]),
            ]),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: ListView.builder(
              itemCount: side.length,
              itemBuilder: (_, i) {
                final on = i == sel;
                return GestureDetector(
                  onTap: () => setState(() => sel = i),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: on ? C.gold.withOpacity(.16) : null,
                      borderRadius: BorderRadius.circular(9),
                      border: on ? Border.all(color: C.border(.6)) : null,
                    ),
                    child: Row(children: [
                      Icon(side[i].icon, size: 18, color: C.gold),
                      const SizedBox(width: 10),
                      Text(side[i].label, style: const TextStyle(fontSize: 13)),
                    ]),
                  ),
                );
              },
            ),
          ),
          Container(
            height: 90,
            margin: const EdgeInsets.all(10),
            decoration: cardDeco(r: 10),
            clipBehavior: Clip.antiAlias,
            child: Stack(fit: StackFit.expand, children: [
              Image.asset('assets/images/hero.jpg', fit: BoxFit.cover),
              Container(color: Colors.black54),
              const Center(
                  child: Text('رشت، شهر فرصت‌ها',
                      style: TextStyle(fontSize: 12, color: C.goldLight))),
            ]),
          ),
        ]),
      );

  Widget _topbar() => Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: C.border(.25)))),
        child: Row(children: [
          const Icon(Icons.notifications_none_rounded, color: C.gold),
          const SizedBox(width: 14),
          const Text('مهرشاد', style: TextStyle(fontSize: 13)),
          const SizedBox(width: 8),
          const Icon(Icons.account_circle_outlined, color: C.gold),
          const Spacer(),
          SizedBox(
              width: 420,
              child: SearchField('جستجو در فایل‌ها، فایل‌ها، مشتریان...')),
        ]),
      );

  Widget _footer() => Container(
        height: 34,
        decoration: BoxDecoration(
            border: Border(top: BorderSide(color: C.border(.25)))),
        child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Real Estate', style: TextStyle(fontSize: 11, color: C.sub)),
          SizedBox(width: 28),
          Text('CRM', style: TextStyle(fontSize: 11, color: C.sub)),
          SizedBox(width: 28),
          Text('Accounting', style: TextStyle(fontSize: 11, color: C.sub)),
          SizedBox(width: 28),
          Text('Analytics', style: TextStyle(fontSize: 11, color: C.sub)),
          SizedBox(width: 28),
          Text('AI', style: TextStyle(fontSize: 11, color: C.sub)),
        ]),
      );

  Widget _panel(String title, Widget child, {Widget? trailing}) => Container(
        padding: const EdgeInsets.all(14),
        decoration: cardDeco(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            if (trailing != null) trailing,
            const Spacer(),
            Text(title,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          ]),
          const SizedBox(height: 12),
          child,
        ]),
      );

  Widget _content() => Column(children: [
        // Row 1: quick access | hero+big buttons | plan
        SizedBox(
          height: 300,
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(flex: 3, child: _plan()),
            const SizedBox(width: 14),
            Expanded(flex: 7, child: _hero()),
            const SizedBox(width: 14),
            Expanded(flex: 3, child: _quick()),
          ]),
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 260,
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(flex: 3, child: _stats()),
            const SizedBox(width: 14),
            Expanded(flex: 3, child: _calendar()),
            const SizedBox(width: 14),
            Expanded(flex: 4, child: _followups()),
          ]),
        ),
      ]);

  Widget _plan() => Column(children: [
        Expanded(
          child: _panel(
              'پنل شما',
              Row(children: [
                Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('ویژه - خرفه‌ای',
                      style: TextStyle(color: C.goldLight, fontSize: 12)),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                    decoration: BoxDecoration(
                        gradient: goldGradient,
                        borderRadius: BorderRadius.circular(8)),
                    child: const Text('ارتقای پنل',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                            fontSize: 12)),
                  ),
                ])),
                const RingStat('۱۳', 'روز باقی‌مانده', progress: .45, size: 80),
              ])),
        ),
        const SizedBox(height: 14),
        Expanded(
          child: _panel(
              'آمار کلی',
              Column(children: [
                for (final l in adListings.take(3))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(children: [
                      Expanded(
                          child: Text(l.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 11))),
                      const SizedBox(width: 6),
                      ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: Image.asset(l.image,
                              width: 28, height: 20, fit: BoxFit.cover)),
                    ]),
                  ),
              ])),
        ),
      ]);

  Widget _hero() => Container(
        decoration: cardDeco(),
        clipBehavior: Clip.antiAlias,
        child: Stack(fit: StackFit.expand, children: [
          Image.asset('assets/images/banner.jpg', fit: BoxFit.cover),
          Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black.withOpacity(.35), Colors.black87]))),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              const GoldText('به یارمارکت خوش آمدید', size: 22),
              const SizedBox(height: 4),
              const Text('مدیریت هوشمند املاک، ارتباط بهتر، معاملات مطمئن',
                  style: TextStyle(fontSize: 12, color: C.text)),
              const Spacer(),
              Row(children: [
                for (final f in const [
                  Feature('فروش', Icons.home_rounded),
                  Feature('اجاره', Icons.vpn_key_rounded),
                  Feature('متقاضیان', Icons.groups_rounded),
                  Feature('آگهی‌ها', Icons.campaign_rounded),
                ])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: GoldIconBox(f.label, f.icon, h: 84),
                    ),
                  ),
              ]),
            ]),
          ),
        ]),
      );

  Widget _quick() => _panel(
        'دسترسی سریع',
        Expanded(
          child: GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [
              for (final f in const [
                Feature('ثبت فایل جدید', Icons.note_add_rounded),
                Feature('فایل‌ها', Icons.description_rounded),
                Feature('متقاضیان', Icons.person_search_rounded),
                Feature('آگهی‌ها', Icons.campaign_rounded),
                Feature('بایگانی', Icons.inventory_2_rounded),
                Feature('قراردادها', Icons.assignment_rounded),
                Feature('حسابداری', Icons.calculate_rounded),
                Feature('گزارشات', Icons.bar_chart_rounded),
                Feature('تنظیمات', Icons.settings_rounded),
              ])
                Container(
                  decoration: cardDeco(r: 10, fill: C.card2),
                  child: Icon(f.icon, color: C.gold, size: 22),
                ),
            ],
          ),
        ),
      );

  Widget _stats() => _panel(
        'آمار کلی',
        const Expanded(
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
            Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              RingStat('۴۸', 'مشتریان فعال', progress: .6),
              RingStat('۳۴', 'آگهی فعال', progress: .5),
            ]),
            Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              RingStat('۱۲۳', 'مجموع فایل‌ها', progress: .8),
              RingStat('۲۴', 'معاملات تکمیل شده', progress: .4),
            ]),
          ]),
        ),
      );

  Widget _calendar() => _panel(
        'تقویم کاری  ·  آذر ۱۴۰۳',
        Expanded(
          child: Column(children: [
            Expanded(
              child: GridView.count(
                crossAxisCount: 7,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final d in const ['ش', 'ی', 'د', 'س', 'چ', 'پ', 'ج'])
                    Center(
                        child: Text(d,
                            style: const TextStyle(fontSize: 10, color: C.sub))),
                  for (int i = 1; i <= 28; i++)
                    Center(
                      child: Container(
                        width: 22,
                        height: 22,
                        alignment: Alignment.center,
                        decoration: i == 3
                            ? const BoxDecoration(
                                shape: BoxShape.circle, gradient: goldGradient)
                            : null,
                        child: Text(fa(i),
                            style: TextStyle(
                                fontSize: 10,
                                color: i == 3 ? Colors.black : C.text)),
                      ),
                    ),
                ],
              ),
            ),
          ]),
        ),
      );

  Widget _followups() {
    const rows = [
      ('تماس با آقای رضایی', '۱۴۰۳/۰۹/۰۳', C.red),
      ('ملاقات با مستأجر', '۱۴۰۳/۰۹/۰۴', C.red),
      ('پیگیری سند', '۱۴۰۳/۰۹/۰۵', C.blue),
      ('قرارداد فروش', '۱۴۰۳/۰۹/۱۰', C.green),
      ('پرداخت کمیسیون', '۱۴۰۳/۰۹/۱۲', C.red),
    ];
    return _panel(
      'پیگیری‌ها و یادآوری‌ها',
      Expanded(
        child: Column(children: [
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(color: r.$3, shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Text(r.$2, style: const TextStyle(fontSize: 10.5, color: C.sub)),
                const Spacer(),
                Text(r.$1, style: const TextStyle(fontSize: 12)),
                const SizedBox(width: 8),
                const Icon(Icons.circle, size: 10, color: C.gold),
              ]),
            ),
          const Spacer(),
          const Align(
              alignment: Alignment.centerLeft,
              child: Text('مشاهده همه ›',
                  style: TextStyle(fontSize: 11, color: C.goldLight))),
        ]),
      ),
    );
  }
}
