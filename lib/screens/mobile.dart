import 'package:flutter/material.dart';
import '../theme.dart';
import '../data.dart';
import '../widgets.dart';

// ───────────── Splash ─────────────
class SplashScreen extends StatelessWidget {
  final VoidCallback onEnter;
  const SplashScreen({super.key, required this.onEnter});
  @override
  Widget build(BuildContext context) => Scaffold(
        body: Stack(fit: StackFit.expand, children: [
          Image.asset('assets/images/hero.jpg', fit: BoxFit.cover),
          Container(
              decoration: BoxDecoration(
                  gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                Colors.black.withOpacity(.85),
                Colors.black.withOpacity(.1),
                Colors.black.withOpacity(.95)
              ],
                      stops: const [0, .45, .85]))),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                const SizedBox(height: 40),
                ShaderMask(
                    shaderCallback: (r) => goldGradient.createShader(r),
                    child: const Icon(Icons.home_work_rounded,
                        size: 84, color: Colors.white)),
                const GoldText('یارمارکت', size: 40),
                const SizedBox(height: 6),
                const Text('همه چیز برای یک معامله مطمئن',
                    style: TextStyle(fontSize: 14, color: C.text)),
                const Spacer(),
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.45,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    GoldIconBox('فروش', Icons.home_rounded, onTap: onEnter),
                    GoldIconBox('اجاره', Icons.vpn_key_rounded, onTap: onEnter),
                    GoldIconBox('متقاضیان', Icons.groups_rounded, onTap: onEnter),
                    GoldIconBox('آگهی‌ها', Icons.campaign_rounded, onTap: onEnter),
                  ],
                ),
                const SizedBox(height: 14),
              ]),
            ),
          ),
        ]),
      );
}

// ───────────── Sales ─────────────
class SalesPage extends StatelessWidget {
  const SalesPage({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(children: [
          const TopBar('فروش', trailing: Icons.shopping_bag_outlined),
          const SearchField('جستجو در املاک...'),
          const SizedBox(height: 10),
          const ChipsRow(['همه', 'مقاله', 'زمین', 'ویلا', 'آپارتمان']),
          const SizedBox(height: 12),
          Expanded(
              child: ListView(
                  children: [for (final l in listings) ListingCard(l)])),
        ]),
      );
}

// ───────────── Map ─────────────
class MapPage extends StatelessWidget {
  const MapPage({super.key});
  @override
  Widget build(BuildContext context) {
    final pins = const [
      Offset(.15, .08), Offset(.45, .06), Offset(.80, .12), Offset(.10, .24),
      Offset(.55, .24), Offset(.35, .35), Offset(.85, .38), Offset(.20, .46),
      Offset(.62, .48), Offset(.88, .54), Offset(.48, .62), Offset(.28, .70),
    ];
    return SafeArea(
      child: Column(children: [
        const TopBar('نقشه املاک',
            leading: Icons.arrow_back_ios_new_rounded,
            trailing: Icons.refresh_rounded),
        const SearchField('جستجو در نقشه...'),
        const SizedBox(height: 10),
        const ChipsRow(['فروش', 'آپارتمان', 'ویلا', 'زمین', 'تفصیلی']),
        const SizedBox(height: 10),
        Expanded(
          child: Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            decoration: cardDeco(),
            clipBehavior: Clip.antiAlias,
            child: LayoutBuilder(builder: (ctx, c) {
              return Stack(children: [
                Positioned.fill(
                    child: Image.asset('assets/images/map.jpg', fit: BoxFit.cover)),
                for (final p in pins)
                  Positioned(
                    left: p.dx * c.maxWidth,
                    top: p.dy * c.maxHeight,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          shape: BoxShape.circle,
                          border: Border.all(color: C.gold, width: 2)),
                      child: const Icon(Icons.home_rounded, color: C.gold, size: 16),
                    ),
                  ),
                Positioned(
                  left: 10,
                  right: 10,
                  bottom: 10,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: Colors.black.withOpacity(.88),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: C.border())),
                    child: Row(children: [
                      ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset('assets/images/ad1.jpg',
                              width: 56, height: 56, fit: BoxFit.cover)),
                      const SizedBox(width: 10),
                      const Expanded(
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                            Text('آپارتمان در گلسار',
                                style: TextStyle(
                                    fontWeight: FontWeight.w700, fontSize: 13)),
                            SizedBox(height: 3),
                            Text('۱۴,۸۰۰,۰۰۰,۰۰۰ تومان',
                                style:
                                    TextStyle(color: C.goldLight, fontSize: 12)),
                          ])),
                      const Icon(Icons.bookmark_border_rounded, color: C.gold),
                    ]),
                  ),
                ),
              ]);
            }),
          ),
        ),
      ]),
    );
  }
}

// ───────────── Applicants ─────────────
class ApplicantsPage extends StatelessWidget {
  const ApplicantsPage({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(children: [
          const TopBar('متقاضیان',
              leading: Icons.arrow_back_ios_new_rounded,
              trailing: Icons.person_search_rounded),
          const SegTabs(['خریدار', 'مستأجر', 'موجر']),
          const SizedBox(height: 10),
          const SearchField('جستجو در متقاضیان...'),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: applicants.length,
              itemBuilder: (_, i) {
                final a = applicants[i];
                return Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  padding: const EdgeInsets.all(12),
                  decoration: cardDeco(),
                  child: Row(children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: goldGradient,
                          border: Border.all(color: C.goldLight)),
                      child: const Icon(Icons.person_rounded, color: Colors.black),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(a.name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700, fontSize: 14)),
                            const SizedBox(height: 2),
                            Text('${a.kind} · ${a.detail}',
                                style: const TextStyle(color: C.sub, fontSize: 12)),
                            const SizedBox(height: 4),
                            Row(children: [
                              Icon(Icons.shield_rounded, size: 13, color: a.pc),
                              const SizedBox(width: 4),
                              Text('اولویت: ${a.priority}',
                                  style: const TextStyle(
                                      color: C.sub, fontSize: 11)),
                              const Spacer(),
                              Text(a.date,
                                  style: const TextStyle(
                                      color: C.sub, fontSize: 11)),
                            ]),
                          ]),
                    ),
                  ]),
                );
              },
            ),
          ),
        ]),
      );
}

// ───────────── Ads ─────────────
class AdsPage extends StatelessWidget {
  const AdsPage({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(children: [
          const TopBar('آگهی‌ها',
              leading: Icons.arrow_back_ios_new_rounded,
              trailing: Icons.settings_outlined),
          const SegTabs(['همه', 'فروش', 'اجاره']),
          const SizedBox(height: 10),
          const SearchField('جستجو در آگهی‌ها...'),
          const SizedBox(height: 10),
          Expanded(
              child: ListView(children: [
            for (final l in adListings) ListingCard(l, compact: true)
          ])),
        ]),
      );
}

// ───────────── All features ─────────────
class AllFeaturesPage extends StatelessWidget {
  const AllFeaturesPage({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
        child: ListView(padding: const EdgeInsets.all(16), children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 14),
            child: Center(
                child: Text('همه امکانات',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700))),
          ),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1,
            children: [for (final f in features) GoldIconBox(f.label, f.icon)],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: cardDeco(glow: true, fill: C.card2),
            child: Row(children: [
              const Icon(Icons.chevron_left_rounded, color: C.gold, size: 30),
              const Spacer(),
              const Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('دستیار هوشمند',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                SizedBox(height: 3),
                Text('سریع‌تر، دقیق‌تر، هوشمندتر',
                    style: TextStyle(fontSize: 12, color: C.sub)),
              ]),
              const SizedBox(width: 12),
              ShaderMask(
                  shaderCallback: (r) => goldGradient.createShader(r),
                  child: const Icon(Icons.psychology_rounded,
                      size: 44, color: Colors.white)),
            ]),
          ),
        ]),
      );
}

// ───────────── Drawer menu ─────────────
class AppDrawer extends StatelessWidget {
  final void Function(int) onSelect;
  const AppDrawer({super.key, required this.onSelect});
  @override
  Widget build(BuildContext context) => Drawer(
        backgroundColor: C.bg,
        width: 290,
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, gradient: goldGradient),
                  child: const Icon(Icons.person_rounded, color: Colors.black),
                ),
                const SizedBox(width: 12),
                const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('مهرشاد',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  Text('مدیر کل', style: TextStyle(color: C.sub, fontSize: 11)),
                ]),
              ]),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (_, i) {
                  final m = menuItems[i];
                  final on = i == 0;
                  return GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      onSelect(i);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                      decoration: BoxDecoration(
                        color: on ? C.gold.withOpacity(.14) : null,
                        borderRadius: BorderRadius.circular(10),
                        border: on ? Border.all(color: C.border()) : null,
                      ),
                      child: Row(children: [
                        Icon(m.icon, color: C.gold, size: 20),
                        const SizedBox(width: 12),
                        Text(m.label, style: const TextStyle(fontSize: 14)),
                      ]),
                    ),
                  );
                },
              ),
            ),
            Container(
              margin: const EdgeInsets.all(14),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: cardDeco(r: 24, glow: true),
              child: const Row(children: [
                Icon(Icons.brightness_2_rounded, color: C.gold, size: 18),
                Spacer(),
                Text('AI',
                    style: TextStyle(
                        color: C.goldLight, fontWeight: FontWeight.w800)),
                Spacer(),
                Icon(Icons.power_settings_new_rounded, color: C.gold, size: 18),
              ]),
            ),
          ]),
        ),
      );
}

// ───────────── Mobile shell (bottom nav) ─────────────
class MobileShell extends StatefulWidget {
  const MobileShell({super.key});
  @override
  State<MobileShell> createState() => _MobileShellState();
}

class _MobileShellState extends State<MobileShell> {
  int tab = 0;
  static const pages = <Widget>[
    SalesPage(), MapPage(), AdsPage(), ApplicantsPage(), AllFeaturesPage()
  ];
  static const navs = [
    (Icons.home_rounded, 'خانه'),
    (Icons.shield_outlined, 'فایل‌ها'),
    null,
    (Icons.campaign_outlined, 'آگهی‌ها'),
    (Icons.person_outline_rounded, 'متقاضیان'),
    (Icons.grid_view_rounded, 'امکانات'),
  ];
  // map nav index → page index
  static const navToPage = [0, 1, -1, 2, 3, 4];

  @override
  Widget build(BuildContext context) => Scaffold(
        drawer: AppDrawer(onSelect: (i) {
          const m = {1: 0, 3: 3, 4: 2, 5: 1, 13: 4};
          if (m.containsKey(i)) setState(() => tab = m[i]!);
        }),
        body: IndexedStack(index: tab, children: pages),
        bottomNavigationBar: Container(
          height: 74,
          decoration: BoxDecoration(
              color: Colors.black,
              border: Border(top: BorderSide(color: C.border(.35)))),
          child: Row(children: [
            for (int i = 0; i < navs.length; i++)
              Expanded(
                child: navs[i] == null
                    ? Center(
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: goldGradient,
                              boxShadow: [
                                BoxShadow(
                                    color: C.gold.withOpacity(.5), blurRadius: 14)
                              ]),
                          child: const Icon(Icons.add_rounded,
                              color: Colors.black, size: 30),
                        ),
                      )
                    : GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => setState(() => tab = navToPage[i]),
                        child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(navs[i]!.$1,
                                  color: tab == navToPage[i] ? C.goldLight : C.sub),
                              const SizedBox(height: 3),
                              Text(navs[i]!.$2,
                                  style: TextStyle(
                                      fontSize: 10.5,
                                      color:
                                          tab == navToPage[i] ? C.goldLight : C.sub)),
                            ]),
                      ),
              ),
          ]),
        ),
      );
}
