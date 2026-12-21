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
class FilesPage extends StatelessWidget {
  const FilesPage({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(children: [
          const TopBar('فایل‌ها', trailing: Icons.folder_open_rounded),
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

// ───────────── Mobile dashboard ─────────────
class HomeDashboard extends StatelessWidget {
  final VoidCallback onOpenDrawer;
  final ValueChanged<int> onNavigate;
  const HomeDashboard({super.key, required this.onOpenDrawer, required this.onNavigate});
  Widget metric(String value, String label, IconData icon) => Expanded(
    child: Container(padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: cardDeco(r: 14, fill: C.card2),
      child: Column(children: [Icon(icon, color: C.goldLight, size: 24), const SizedBox(height: 7),
        Text(value, style: const TextStyle(color: C.goldLight, fontSize: 18, fontWeight: FontWeight.w800)),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(color: C.sub, fontSize: 9))])));
  Widget quick(String label, IconData icon, VoidCallback tap) => GestureDetector(onTap: tap,
    child: Container(decoration: cardDeco(r: 13, glow: true, fill: C.card2),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: C.goldLight, size: 27), const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700))])));
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(14, 8, 14, 16), children: [
    Row(children: [
      IconButton(onPressed: onOpenDrawer, icon: const Icon(Icons.menu_rounded, color: C.gold)), const Spacer(),
      const Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        GoldText('یارمارکت', size: 22), Text('مدیریت هوشمند املاک', style: TextStyle(color: C.sub, fontSize: 10))]),
      const SizedBox(width: 9), Container(width: 40, height: 40, decoration: const BoxDecoration(shape: BoxShape.circle, gradient: goldGradient),
        child: const Icon(Icons.home_work_rounded, color: Colors.black)), const SizedBox(width: 8),
      const Icon(Icons.notifications_none_rounded, color: C.gold)]),
    const SizedBox(height: 10),
    Container(height: 166, decoration: cardDeco(r: 18), clipBehavior: Clip.antiAlias,
      child: Stack(fit: StackFit.expand, children: [
        Image.asset('assets/images/banner.jpg', fit: BoxFit.cover),
        Container(decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.centerLeft, end: Alignment.centerRight,
          colors: [Colors.black.withOpacity(.08), Colors.black.withOpacity(.88)]))),
        const Padding(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center, children: [
            GoldText('به یارمارکت خوش آمدید', size: 20), SizedBox(height: 7),
            Text('مدیریت هوشمند املاک، ارتباط بهتر، معاملات مطمئن', textAlign: TextAlign.right,
              style: TextStyle(fontSize: 11, color: C.text))]))])),
    const SizedBox(height: 12),
    Container(padding: const EdgeInsets.all(14), decoration: cardDeco(r: 17, glow: true, fill: C.card2),
      child: Row(children: [
        const Icon(Icons.workspace_premium_rounded, color: C.goldLight, size: 34), const SizedBox(width: 9),
        const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('پنل شما', style: TextStyle(color: C.sub, fontSize: 10)),
          Text('ویژه - حرفه‌ای', style: TextStyle(color: C.goldLight, fontSize: 14, fontWeight: FontWeight.w800))])),
        const SizedBox(width: 8), const Column(children: [
          Text('۱۳', style: TextStyle(color: C.goldLight, fontSize: 23, fontWeight: FontWeight.w900)),
          Text('روز باقی‌مانده', style: TextStyle(color: C.sub, fontSize: 9))]),
        const SizedBox(width: 9), Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
          decoration: BoxDecoration(gradient: goldGradient, borderRadius: BorderRadius.circular(9)),
          child: const Text('ارتقا', style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.w800)))])),
    const SizedBox(height: 15),
    const Row(children: [Icon(Icons.bar_chart_rounded, color: C.gold), SizedBox(width: 7),
      Text('آمار کلی', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800))]),
    const SizedBox(height: 8),
    Row(children: [metric('۴۸', 'مشتریان فعال', Icons.people_alt_rounded), const SizedBox(width: 6),
      metric('۳۴', 'آگهی فعال', Icons.campaign_rounded), const SizedBox(width: 6),
      metric('۱۲۳', 'مجموع فایل‌ها', Icons.description_rounded), const SizedBox(width: 6),
      metric('۲۴', 'معاملات تکمیل‌شده', Icons.verified_rounded)]),
    const SizedBox(height: 15),
    const Row(children: [Icon(Icons.bolt_rounded, color: C.gold), SizedBox(width: 7),
      Text('دسترسی سریع', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800))]),
    const SizedBox(height: 8),
    GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 3,
      mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 1.12, children: [
        quick('آگهی فروش', Icons.campaign_rounded, () => onNavigate(0)),
        quick('ثبت سریع', Icons.add_box_rounded, () => onNavigate(1)),
        quick('فایل‌ها', Icons.folder_open_rounded, () => onNavigate(2)),
        quick('متقاضیان', Icons.groups_rounded, () => onNavigate(3)),
        quick('کارها', Icons.task_alt_rounded, () => onNavigate(4)),
        quick('منو', Icons.grid_view_rounded, onOpenDrawer)]),
    const SizedBox(height: 14),
    Container(padding: const EdgeInsets.all(13), decoration: cardDeco(r: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const Row(children: [Icon(Icons.notifications_active_outlined, color: C.gold), Spacer(),
          Text('پیگیری‌ها و یادآوری‌ها', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800))]),
        const SizedBox(height: 9),
        for (final item in const [
          ('بازدید جدید از آگهی', '۲ ساعت پیش', Icons.campaign_rounded),
          ('درخواست جدید مشتری', '۵ ساعت پیش', Icons.person_add_alt_1_rounded),
          ('یادآوری قرار ملاقات', '۱ روز پیش', Icons.calendar_month_rounded),
        ])
          Container(margin: const EdgeInsets.only(bottom: 7), padding: const EdgeInsets.all(10), decoration: cardDeco(r: 11, fill: C.card2),
            child: Row(children: [Text(item.$2, style: const TextStyle(color: C.sub, fontSize: 10)), const Spacer(),
              Text(item.$1, style: const TextStyle(fontSize: 11)), const SizedBox(width: 8), Icon(item.$3, color: C.gold, size: 18)])),
      ])),
  ]));
}

class QuickRegisterPage extends StatefulWidget {
  const QuickRegisterPage({super.key});
  @override
  State<QuickRegisterPage> createState() => _QuickRegisterPageState();
}
class _QuickRegisterPageState extends State<QuickRegisterPage> {
  final title = TextEditingController(), price = TextEditingController(), area = TextEditingController();
  String kind = 'آپارتمان', deal = 'فروش';
  @override
  void dispose() { title.dispose(); price.dispose(); area.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(16), children: [
    const TopBar('ثبت سریع', trailing: Icons.note_add_rounded),
    Container(padding: const EdgeInsets.all(15), decoration: cardDeco(r: 17), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const GoldText('ثبت فایل جدید', size: 20), const SizedBox(height: 14),
      DropdownButtonFormField<String>(value: deal, decoration: const InputDecoration(labelText: 'نوع معامله'),
        items: const [DropdownMenuItem(value: 'فروش', child: Text('فروش')), DropdownMenuItem(value: 'اجاره', child: Text('اجاره'))],
        onChanged: (v) => setState(() => deal = v ?? deal)),
      const SizedBox(height: 8),
      DropdownButtonFormField<String>(value: kind, decoration: const InputDecoration(labelText: 'نوع ملک'),
        items: const ['آپارتمان','ویلا','زمین','مغازه','مستغلات'].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
        onChanged: (v) => setState(() => kind = v ?? kind)),
      const SizedBox(height: 8), TextField(controller: title, decoration: const InputDecoration(labelText: 'عنوان / نشانی ملک')),
      const SizedBox(height: 8), TextField(controller: area, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'متراژ (متر)')),
      const SizedBox(height: 8), TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'قیمت (تومان)')),
      const SizedBox(height: 16),
      FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: C.gold, foregroundColor: Colors.black),
        onPressed: () {
          if (title.text.trim().isEmpty || price.text.trim().isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('عنوان و قیمت را وارد کنید'))); return;
          }
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('ثبت اولیه انجام شد: ' + kind + ' / ' + deal)));
          title.clear(); area.clear(); price.clear();
        }, icon: const Icon(Icons.check_rounded), label: const Text('ثبت اطلاعات')),
    ])),
  ]));
}

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});
  @override
  State<TasksPage> createState() => _TasksPageState();
}
class _TasksPageState extends State<TasksPage> {
  final done = <bool>[false, false, true, false, false];
  final labels = const ['تماس با آقای رضایی', 'ملاقات با مستأجر', 'پیگیری سند', 'قرارداد فروش', 'پرداخت کمیسیون'];
  @override
  Widget build(BuildContext context) => SafeArea(child: Column(children: [
    const TopBar('کارها', trailing: Icons.task_alt_rounded),
    Expanded(child: ListView.builder(padding: const EdgeInsets.all(14), itemCount: labels.length,
      itemBuilder: (context, i) => Container(margin: const EdgeInsets.only(bottom: 9), decoration: cardDeco(r: 13),
        child: CheckboxListTile(value: done[i], onChanged: (v) => setState(() => done[i] = v ?? false),
          activeColor: C.gold, checkColor: Colors.black, title: Text(labels[i], style: const TextStyle(fontSize: 13)),
          subtitle: Text(i == 0 ? 'امروز · ۱۰:۳۰' : '۱۴۰۳/۰۹/' + fa(i + 3), style: const TextStyle(color: C.sub, fontSize: 11)),
          secondary: const Icon(Icons.notifications_none_rounded, color: C.gold)))),
    )),
  ]));
}

class MobileShell extends StatefulWidget {
  const MobileShell({super.key});
  @override
  State<MobileShell> createState() => _MobileShellState();
}
class _MobileShellState extends State<MobileShell> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  int tab = 5;
  static const pages = <Widget>[AdsPage(), QuickRegisterPage(), FilesPage(), ApplicantsPage(), TasksPage()];
  void select(int index) => setState(() => tab = index);
  @override
  Widget build(BuildContext context) => Scaffold(
    key: scaffoldKey,
    drawer: AppDrawer(onSelect: (i) {
      const routes = <int, int>{1: 2, 2: 2, 3: 3, 4: 0, 5: 2, 6: 1, 7: 4, 8: 2, 9: 4, 10: 4, 11: 4, 12: 4};
      if (i == 0 || i == 13) { setState(() => tab = 5); }
      else if (routes.containsKey(i)) { setState(() => tab = routes[i]!); }
    }),
    body: tab == 5 ? HomeDashboard(onOpenDrawer: () => scaffoldKey.currentState?.openDrawer(), onNavigate: select)
      : IndexedStack(index: tab, children: pages),
    bottomNavigationBar: Container(height: 76,
      decoration: BoxDecoration(color: Colors.black, border: Border(top: BorderSide(color: C.border(.4)))),
      child: Row(children: [
        navItem(0, Icons.campaign_outlined, 'آگهی فروش'),
        navItem(1, Icons.add_box_rounded, 'ثبت سریع', prominent: true),
        navItem(2, Icons.folder_open_rounded, 'فایل'),
        navItem(3, Icons.groups_rounded, 'متقاضی'),
        navItem(4, Icons.task_alt_rounded, 'کارها'),
      ])),
  );
  Widget navItem(int index, IconData icon, String label, {bool prominent = false}) => Expanded(
    child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: () => select(index),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        if (prominent)
          Container(width: 42, height: 42, decoration: BoxDecoration(shape: BoxShape.circle, gradient: goldGradient,
            boxShadow: [BoxShadow(color: C.gold.withOpacity(.4), blurRadius: 12)]),
            child: Icon(icon, color: Colors.black, size: 25))
        else Icon(icon, color: tab == index ? C.goldLight : C.sub, size: 22),
        const SizedBox(height: 3),
        Text(label, style: TextStyle(fontSize: 9, color: tab == index ? C.goldLight : C.sub, fontWeight: FontWeight.w600)),
      ])),
  );
}
