import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Cream rounded card used for clubs, updates, profile sections.
class CampusCard extends StatelessWidget {
  const CampusCard({super.key, required this.child, this.padding = const EdgeInsets.all(18), this.color});
  final Widget child;
  final EdgeInsets padding;
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: color ?? CampusColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.card),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 14, offset: const Offset(0, 6))],
        ),
        child: child,
      );
}

/// Small rounded tag ("Robotics", "Club", "Member").
class TagPill extends StatelessWidget {
  const TagPill(this.label, {super.key, this.accent = false, this.icon});
  final String label;
  final bool accent;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: accent ? CampusColors.terracottaSoft : CampusColors.surfaceTint,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          border: Border.all(color: accent ? CampusColors.outline : CampusColors.hairline),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (icon != null) ...[Icon(icon, size: 12, color: CampusColors.terracotta), const SizedBox(width: 4)],
          Text(label,
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: accent ? CampusColors.terracotta : CampusColors.navyText)),
        ]),
      );
}

/// Pill search bar + round filter button from the Directory screen.
class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({super.key, this.hint = 'Search clubs, project teams, tags...', this.onFilter, this.onChanged});
  final String hint;
  final VoidCallback? onFilter;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) => Row(children: [
        Expanded(
          child: TextField(
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: const Icon(Icons.search, size: 20),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadii.pill),
                borderSide: const BorderSide(color: CampusColors.hairline),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Material(
          color: CampusColors.surface,
          shape: const CircleBorder(side: BorderSide(color: CampusColors.hairline)),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onFilter,
            child: const SizedBox(width: 50, height: 50, child: Icon(Icons.tune, size: 20, color: CampusColors.navyText)),
          ),
        ),
      ]);
}

/// Horizontally scrolling category chips: navy when selected.
class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key, required this.labels, required this.selected, required this.onSelected});
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 38,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: labels.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (_, i) => ChoiceChip(
            label: Text(labels[i]),
            selected: i == selected,
            onSelected: (_) => onSelected(i),
            labelStyle: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: i == selected ? CampusColors.onNavy : CampusColors.navyText,
            ),
          ),
        ),
      );
}

/// Dark navy hero banner ("Find Where You Belong").
class HeroCard extends StatelessWidget {
  const HeroCard({super.key, required this.tag, required this.title, required this.body, this.image});
  final String tag, title, body;
  final Widget? image;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: CampusColors.navy, borderRadius: BorderRadius.circular(AppRadii.hero)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (image != null) ClipRRect(borderRadius: BorderRadius.circular(20), child: image),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(color: CampusColors.outline, borderRadius: BorderRadius.circular(AppRadii.pill)),
                child: Text(tag, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: CampusColors.navy)),
              ),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: CampusColors.onNavy)),
              const SizedBox(height: 8),
              Text(body, style: const TextStyle(fontSize: 12.5, height: 1.5, color: CampusColors.onNavyMuted)),
              const SizedBox(height: 6),
            ]),
          ),
        ]),
      );
}

/// Section heading with trailing badge/action ("Featured Opportunities  5 active").
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.badge, this.trailing});
  final String title;
  final String? badge;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        if (badge != null) ...[const SizedBox(width: 8), TagPill(badge!)],
        const Spacer(),
        ?trailing,
      ]);
}

/// Round avatar with terracotta ring (top-right of every screen).
class RingAvatar extends StatelessWidget {
  const RingAvatar({super.key, this.image, this.size = 44});
  final ImageProvider? image;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(2.5),
        decoration: const BoxDecoration(shape: BoxShape.circle, color: CampusColors.outline),
        child: CircleAvatar(
          backgroundColor: CampusColors.navy,
          backgroundImage: image,
          child: image == null ? const Icon(Icons.person, color: Colors.white) : null,
        ),
      );
}
