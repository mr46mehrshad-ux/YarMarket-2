import 'package:flutter/material.dart';
import 'theme.dart';
import 'data.dart';

class GoldText extends StatelessWidget {
  final String text;
  final double size;
  final FontWeight weight;
  const GoldText(this.text,
      {super.key, this.size = 20, this.weight = FontWeight.w800});
  @override
  Widget build(BuildContext context) => ShaderMask(
        shaderCallback: (r) => goldGradient.createShader(r),
        child: Text(text,
            style: TextStyle(
                fontSize: size, fontWeight: weight, color: Colors.white)),
      );
}

class GoldIconBox extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final double h;
  const GoldIconBox(this.label, this.icon, {super.key, this.onTap, this.h = 92});
  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: h,
          decoration: cardDeco(glow: true, fill: C.card2),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            ShaderMask(
              shaderCallback: (r) => goldGradient.createShader(r),
              child: Icon(icon, size: 34, color: Colors.white),
            ),
            const SizedBox(height: 6),
            Text(label,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w600, color: C.text)),
          ]),
        ),
      );
}

class TopBar extends StatelessWidget {
  final String title;
  final IconData leading, trailing;
  const TopBar(this.title,
      {super.key,
      this.leading = Icons.menu_rounded,
      this.trailing = Icons.notifications_none_rounded});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        child: Row(children: [
          Icon(trailing, color: C.gold),
          Expanded(
              child: Center(
                  child: Text(title,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w700)))),
          GestureDetector(
            onTap: () => Scaffold.maybeOf(context)?.openDrawer(),
            child: Icon(leading, color: C.gold),
          ),
        ]),
      );
}

class SearchField extends StatelessWidget {
  final String hint;
  const SearchField(this.hint, {super.key});
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        height: 44,
        decoration: cardDeco(r: 14),
        child: Row(children: [
          const Icon(Icons.search_rounded, color: C.gold, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: C.sub, fontSize: 13),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ]),
      );
}

class ChipsRow extends StatefulWidget {
  final List<String> items;
  const ChipsRow(this.items, {super.key});
  @override
  State<ChipsRow> createState() => _ChipsRowState();
}

class _ChipsRowState extends State<ChipsRow> {
  int sel = 0;
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 34,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          scrollDirection: Axis.horizontal,
          itemCount: widget.items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) {
            final on = i == sel;
            return GestureDetector(
              onTap: () => setState(() => sel = i),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: on ? goldGradient : null,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: C.border(.6)),
                ),
                child: Text(widget.items[i],
                    style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: on ? Colors.black : C.text)),
              ),
            );
          },
        ),
      );
}

class SegTabs extends StatefulWidget {
  final List<String> items;
  const SegTabs(this.items, {super.key});
  @override
  State<SegTabs> createState() => _SegTabsState();
}

class _SegTabsState extends State<SegTabs> {
  int sel = 0;
  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(3),
        height: 40,
        decoration: cardDeco(r: 12),
        child: Row(
          children: List.generate(widget.items.length, (i) {
            final on = i == sel;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => sel = i),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: on ? goldGradient : null,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(widget.items[i],
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: on ? Colors.black : C.text)),
                ),
              ),
            );
          }),
        ),
      );
}

class ListingCard extends StatelessWidget {
  final Listing l;
  final bool compact;
  const ListingCard(this.l, {super.key, this.compact = false});
  Widget _stat(IconData i, String t) => Row(children: [
        Icon(i, size: 14, color: C.gold),
        const SizedBox(width: 4),
        Text(t, style: const TextStyle(fontSize: 11, color: C.sub)),
      ]);
  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.all(8),
        decoration: cardDeco(),
        child: Row(children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(l.image, width: 92, height: 92, fit: BoxFit.cover)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(l.title,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              Text(l.price,
                  style: const TextStyle(fontSize: 12, color: C.goldLight)),
              const SizedBox(height: 6),
              Row(children: [
                _stat(Icons.bed_rounded, '${fa(l.beds)} خواب'),
                const SizedBox(width: 10),
                _stat(Icons.local_parking_rounded, fa(l.parking)),
                const Spacer(),
                Text(l.date, style: const TextStyle(fontSize: 10, color: C.sub)),
              ]),
            ]),
          ),
        ]),
      );
    }
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      decoration: cardDeco(),
      clipBehavior: Clip.antiAlias,
      child: Column(children: [
        Stack(children: [
          Image.asset(l.image,
              height: 170, width: double.infinity, fit: BoxFit.cover),
          Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                    color: Colors.black54, shape: BoxShape.circle),
                child: const Icon(Icons.favorite_border_rounded,
                    color: C.goldLight, size: 18),
              )),
        ]),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.title,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(l.price,
                style: const TextStyle(fontSize: 13, color: C.goldLight)),
            const SizedBox(height: 8),
            Row(children: [
              _stat(Icons.bed_rounded, '${fa(l.beds)} خواب'),
              const SizedBox(width: 14),
              _stat(Icons.local_parking_rounded, '${fa(l.parking)} پارکینگ'),
              const SizedBox(width: 14),
              _stat(Icons.square_foot_rounded, '${fa(l.area)} متر'),
            ]),
          ]),
        ),
      ]),
    );
  }
}

class RingStat extends StatelessWidget {
  final String value, label;
  final double progress, size;
  const RingStat(this.value, this.label,
      {super.key, this.progress = .7, this.size = 74});
  @override
  Widget build(BuildContext context) => Column(children: [
        SizedBox(
          width: size,
          height: size,
          child: Stack(alignment: Alignment.center, children: [
            SizedBox(
              width: size,
              height: size,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 4,
                color: C.gold,
                backgroundColor: C.gold.withOpacity(.15),
              ),
            ),
            Text(value,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800, color: C.goldLight)),
          ]),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12, color: C.text)),
      ]);
}
