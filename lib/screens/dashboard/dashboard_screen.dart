import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/campus_widgets.dart';
import '../../widgets/bottom_navigation.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_textfield.dart';

/// Main shell: Directory / Updates / My Profile (Account = logout, handled
/// inside BottomNavigation). Uses sample data until wired to Firestore.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key, this.initialName, this.showWelcome = false});

  final String? initialName;
  final bool showWelcome;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    if (widget.showWelcome) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: CampusColors.navy,
            content: Text('Welcome to Campus Connect${widget.initialName != null ? ', ${widget.initialName}' : ''}!'),
          ),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CampusColors.background,
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _index.clamp(0, 2),
          children: [
            const _DirectoryPage(),
            const _UpdatesPage(),
            _ProfilePage(initialName: widget.initialName),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        selectedIndex: _index,
        onDestinationSelected: (i) {
          if (i > 2) return; // Account = logout, handled by BottomNavigation
          setState(() => _index = i);
        },
      ),
    );
  }
}

// ───────────────────────── Directory ─────────────────────────

class _Club {
  const _Club({
    required this.name,
    required this.category,
    required this.isProject,
    required this.tags,
    required this.subtitle,
    required this.description,
    required this.members,
    required this.status,
    required this.icon,
    this.slots,
  });
  final String name, category, subtitle, description, status;
  final bool isProject;
  final List<String> tags;
  final int members;
  final int? slots;
  final IconData icon;
}

const _clubs = <_Club>[
  _Club(
    name: 'Robotics Club',
    category: 'Robotics',
    isProject: false,
    tags: ['Robotics', 'Club'],
    subtitle: 'Tech / Engineering',
    description: 'Building next-gen rover bots for university design challenges and international collegiate competitions.',
    members: 148,
    slots: 3,
    status: 'Accepting Members',
    icon: Icons.precision_manufacturing_outlined,
  ),
  _Club(
    name: 'Art Club',
    category: 'Design & Arts',
    isProject: false,
    tags: ['Design', 'Socialization'],
    subtitle: 'Creative / Arts',
    description: 'A club for artists to express creativity, share ideas, and explore different art styles.',
    members: 92,
    status: 'Bi-weekly Critiques',
    icon: Icons.palette_outlined,
  ),
  _Club(
    name: 'Campus Social Impact Initiative',
    category: 'Entrepreneurship',
    isProject: false,
    tags: ['Social Impact', 'Initiative'],
    subtitle: 'Community / Action',
    description: 'Organizing campus food recovery programs, sustainability hackathons, and local community drives.',
    members: 64,
    status: 'Active Volunteer Drives',
    icon: Icons.volunteer_activism_outlined,
  ),
  _Club(
    name: 'AI Training 2026',
    category: 'Academics',
    isProject: true,
    tags: ['Project', 'Robotics'],
    subtitle: 'University Machine Learning Challenge',
    description: 'A project team training models for the annual university machine learning challenge.',
    members: 21,
    slots: 5,
    status: 'Competition',
    icon: Icons.psychology_outlined,
  ),
];

const _categories = ['Academics', 'Design & Arts', 'Music', 'Entrepreneurship', 'Robotics', 'Cultural'];

class _DirectoryPage extends StatefulWidget {
  const _DirectoryPage();

  @override
  State<_DirectoryPage> createState() => _DirectoryPageState();
}

class _DirectoryPageState extends State<_DirectoryPage> {
  String _keyword = '';
  int _category = 0; // 0 = All
  int _type = 0; // 0 all, 1 clubs, 2 projects
  final _requested = <String>{};

  List<_Club> get _filtered => _clubs.where((c) {
        final k = _keyword.trim().toLowerCase();
        final matchesKeyword = k.isEmpty ||
            c.name.toLowerCase().contains(k) ||
            c.description.toLowerCase().contains(k) ||
            c.tags.any((t) => t.toLowerCase().contains(k));
        final matchesCategory = _category == 0 || c.category == _categories[_category - 1];
        final matchesType = _type == 0 || (_type == 1 ? !c.isProject : c.isProject);
        return matchesKeyword && matchesCategory && matchesType;
      }).toList();

  void _openFilter() {
    var keyword = _keyword;
    var category = _category;
    var type = _type;
    final controller = TextEditingController(text: _keyword);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: CampusColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.sheet)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final matches = _clubs.where((c) {
            final k = keyword.trim().toLowerCase();
            return (k.isEmpty || c.name.toLowerCase().contains(k) || c.tags.any((t) => t.toLowerCase().contains(k))) &&
                (category == 0 || c.category == _categories[category - 1]) &&
                (type == 0 || (type == 1 ? !c.isProject : c.isProject));
          }).toList();

          Widget chip(String label, bool selected, VoidCallback onTap) => ChoiceChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) => onTap(),
                labelStyle: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: selected ? CampusColors.onNavy : CampusColors.navyText,
                ),
              );

          return Padding(
            padding: EdgeInsets.fromLTRB(22, 22, 22, 22 + MediaQuery.of(ctx).viewInsets.bottom),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(children: [
                    Text('Search & Filter', style: Theme.of(ctx).textTheme.titleLarge),
                    const Spacer(),
                    _RoundIconButton(icon: Icons.close, onTap: () => Navigator.pop(ctx)),
                  ]),
                  const SizedBox(height: 18),
                  const _FieldLabel('Keyword'),
                  TextField(
                    controller: controller,
                    onChanged: (v) => setSheet(() => keyword = v),
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      prefixIcon: const Icon(Icons.search, size: 20),
                      suffixIcon: TextButton(
                        onPressed: () {
                          controller.clear();
                          setSheet(() => keyword = '');
                        },
                        child: const Text('Clear'),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const _FieldLabel('Category'),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    chip('All (${_clubs.length})', category == 0, () => setSheet(() => category = 0)),
                    for (var i = 0; i < _categories.length; i++)
                      chip(_categories[i], category == i + 1, () => setSheet(() => category = i + 1)),
                  ]),
                  const SizedBox(height: 18),
                  const _FieldLabel('Type'),
                  Wrap(spacing: 8, children: [
                    chip('All Types', type == 0, () => setSheet(() => type = 0)),
                    chip('Clubs Only', type == 1, () => setSheet(() => type = 1)),
                    chip('Projects Only', type == 2, () => setSheet(() => type = 2)),
                  ]),
                  const SizedBox(height: 18),
                  Row(children: [
                    const _FieldLabel('Matching results'),
                    const Spacer(),
                    Text('${matches.length} found', style: Theme.of(ctx).textTheme.bodySmall),
                  ]),
                  for (final c in matches.take(2))
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(14),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: CampusColors.background.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(c.name, style: Theme.of(ctx).textTheme.titleSmall),
                        const SizedBox(height: 2),
                        Text(c.subtitle, style: Theme.of(ctx).textTheme.bodySmall),
                      ]),
                    ),
                  const SizedBox(height: 14),
                  Row(children: [
                    Expanded(
                      child: CustomButton(
                        label: 'Reset',
                        secondary: true,
                        onPressed: () {
                          setState(() {
                            _keyword = '';
                            _category = 0;
                            _type = 0;
                          });
                          Navigator.pop(ctx);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        label: 'Apply filters',
                        onPressed: () {
                          setState(() {
                            _keyword = keyword;
                            _category = category;
                            _type = type;
                          });
                          Navigator.pop(ctx);
                        },
                      ),
                    ),
                  ]),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      children: [
        Row(children: [
          Text('CampusConnect', style: Theme.of(context).textTheme.headlineMedium),
          const Spacer(),
          const RingAvatar(),
        ]),
        const SizedBox(height: 16),
        SearchFilterBar(
          onChanged: (v) => setState(() => _keyword = v),
          onFilter: _openFilter,
        ),
        const SizedBox(height: 14),
        CategoryChips(
          labels: ['All (${_clubs.length})', ..._categories],
          selected: _category,
          onSelected: (i) => setState(() => _category = i),
        ),
        const SizedBox(height: 18),
        const HeroCard(
          tag: 'Explore Clubs',
          title: 'Find Where You Belong',
          body: "Follow your passions, meet your people, and explore every community crafted for you — to your heart's desire.",
          image: SizedBox(
            height: 130,
            width: double.infinity,
            child: DecoratedBox(
              decoration: BoxDecoration(color: CampusColors.surfaceTint),
              child: Icon(Icons.groups_2_outlined, size: 64, color: CampusColors.navy),
            ),
          ),
        ),
        const SizedBox(height: 24),
        SectionHeader(
          'Featured Opportunities',
          badge: '${results.length} active',
          trailing: const Row(mainAxisSize: MainAxisSize.min, children: [
            Text('Map View', style: TextStyle(fontSize: 11, color: CampusColors.terracotta, fontWeight: FontWeight.w600)),
            SizedBox(width: 3),
            Icon(Icons.location_on_outlined, size: 14, color: CampusColors.terracotta),
          ]),
        ),
        const SizedBox(height: 12),
        if (results.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: Text('No clubs match your filters.')),
          ),
        for (final c in results)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _ClubCard(
              club: c,
              requested: _requested.contains(c.name),
              onRequest: () => setState(() {
                _requested.contains(c.name) ? _requested.remove(c.name) : _requested.add(c.name);
              }),
            ),
          ),
      ],
    );
  }
}

class _ClubCard extends StatelessWidget {
  const _ClubCard({required this.club, required this.requested, required this.onRequest});
  final _Club club;
  final bool requested;
  final VoidCallback onRequest;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return CampusCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: CampusColors.surfaceTint, borderRadius: BorderRadius.circular(14)),
            child: Icon(club.icon, color: CampusColors.terracotta),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Wrap(spacing: 6, runSpacing: 4, children: [for (final tag in club.tags) TagPill(tag, accent: true)]),
              const SizedBox(height: 6),
              Text(club.name, style: t.titleMedium),
              Text(club.subtitle, style: t.bodySmall),
            ]),
          ),
          const Icon(Icons.bookmark_border, size: 20, color: CampusColors.navyText),
        ]),
        const SizedBox(height: 12),
        Text(club.description, style: t.bodyMedium),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 6, children: [
          TagPill('${club.members} members', icon: Icons.people_outline),
          if (club.slots != null) TagPill('${club.slots} slots open', icon: Icons.bubble_chart_outlined),
        ]),
        const SizedBox(height: 6),
        TagPill(club.status, accent: true),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(
            child: CustomButton(
              label: requested ? 'Requested' : 'Request to Join',
              secondary: requested,
              onPressed: onRequest,
            ),
          ),
          const SizedBox(width: 10),
          _RoundIconButton(icon: Icons.chevron_right, filled: true, size: 48, onTap: () {}),
        ]),
      ]),
    );
  }
}

// ───────────────────────── Updates ─────────────────────────

class _Update {
  const _Update(this.author, this.role, this.time, this.club, this.title, this.body, {this.rsvp = false, this.progress});
  final String author, role, time, club, title, body;
  final bool rsvp;
  final double? progress;
}

const _updates = <_Update>[
  _Update('Maya Patel', 'Tech Lead', '2 hours ago', 'Robotics & Autonomous',
      'Robotics Club: Software Workshop This Thursday',
      'We are hosting an introduction to ROS2 and LiDAR sensors at MakerSpace Lab 204.',
      rsvp: true),
  _Update('Carlos Ortiz', 'Project Manager', '1 day ago', 'Milestone 2',
      'Milestone 2: AI Study Companion Testing Complete!',
      'The AI Study Companion has successfully completed testing, verifying that its core features work as expected and meet the defined acceptance criteria.',
      progress: 0.94),
  _Update('Campus Life Council', 'Official University Board', 'Due Oct 28', 'Grants',
      'Spring Club Grant Applications Open',
      'Eligible clubs can apply for up to ₱35,500 in equipment and project funding for the upcoming semester.'),
];

class _UpdatesPage extends StatefulWidget {
  const _UpdatesPage();

  @override
  State<_UpdatesPage> createState() => _UpdatesPageState();
}

class _UpdatesPageState extends State<_UpdatesPage> {
  int _filter = 0;
  final _going = <int>{};

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      children: [
        Row(children: [
          Text('Updates', style: t.headlineMedium),
          const Spacer(),
          const RingAvatar(),
        ]),
        const SizedBox(height: 14),
        CategoryChips(
          labels: const ['All Updates (3)', 'My Clubs (1)', 'General'],
          selected: _filter,
          onSelected: (i) => setState(() => _filter = i),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < _updates.length; i++)
          if (_filter == 0 || (_filter == 1 && i < 2) || (_filter == 2 && i == 2))
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: CampusCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const RingAvatar(size: 40),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Wrap(spacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                        Text(_updates[i].author, style: t.titleSmall),
                        TagPill(_updates[i].role, accent: true),
                      ]),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  Text(_updates[i].time, style: t.bodySmall),
                  const SizedBox(height: 10),
                  TagPill(_updates[i].club),
                  const SizedBox(height: 10),
                  Text(_updates[i].title, style: t.titleMedium),
                  const SizedBox(height: 6),
                  Text(_updates[i].body, style: t.bodyMedium),
                  if (_updates[i].progress != null) ...[
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(value: _updates[i].progress, minHeight: 6),
                      )),
                      const SizedBox(width: 10),
                      Text('${(_updates[i].progress! * 100).round()}%', style: t.labelMedium),
                    ]),
                  ],
                  if (_updates[i].rsvp) ...[
                    const SizedBox(height: 14),
                    CustomButton(
                      label: _going.contains(i) ? "You're going (35 attending)" : 'RSVP (34 attending)',
                      secondary: _going.contains(i),
                      onPressed: () => setState(() {
                        _going.contains(i) ? _going.remove(i) : _going.add(i);
                      }),
                    ),
                  ],
                ]),
              ),
            ),
      ],
    );
  }
}

// ───────────────────────── Profile ─────────────────────────

class _ProfilePage extends StatefulWidget {
  const _ProfilePage({this.initialName});
  final String? initialName;

  @override
  State<_ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<_ProfilePage> {
  late String _name = widget.initialName ?? 'Jorge Ryan Insila';
  String _program = 'Junior • Information Technology & Human Factors';
  String _about = 'Exploring AI Training';
  final _interests = <String>['Arts & Design', 'AI Training', 'Coding', 'UI/UX Design', 'Sustainable Tech', 'Product Management'];
  bool _showEmail = true;
  bool _announcements = true;

  void _edit() {
    final name = TextEditingController(text: _name);
    final program = TextEditingController(text: _program);
    final about = TextEditingController(text: _about);
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: CampusColors.surface,
        insetPadding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadii.sheet)),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Text('Manage Profile & Interests', style: Theme.of(ctx).textTheme.titleMedium),
                const Spacer(),
                _RoundIconButton(icon: Icons.close, onTap: () => Navigator.pop(ctx)),
              ]),
              const SizedBox(height: 16),
              CustomTextField(label: 'Name', controller: name),
              const SizedBox(height: 14),
              CustomTextField(label: 'Year / Program', controller: program),
              const SizedBox(height: 14),
              CustomTextField(label: 'About', controller: about),
              const SizedBox(height: 20),
              Row(children: [
                Expanded(child: CustomButton(label: 'Cancel', secondary: true, onPressed: () => Navigator.pop(ctx))),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Save',
                    onPressed: () {
                      setState(() {
                        _name = name.text.trim().isEmpty ? _name : name.text.trim();
                        _program = program.text.trim();
                        _about = about.text.trim();
                      });
                      Navigator.pop(ctx);
                    },
                  ),
                ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _switchRow(IconData icon, String title, String sub, bool value, ValueChanged<bool> onChanged) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: CampusColors.surfaceTint, borderRadius: BorderRadius.circular(18)),
      child: Row(children: [
        Icon(icon, size: 20, color: CampusColors.navyText),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: Theme.of(context).textTheme.titleSmall),
            Text(sub, style: Theme.of(context).textTheme.bodySmall),
          ]),
        ),
        Switch(value: value, onChanged: onChanged),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        Center(
          child: Container(
            width: 84,
            height: 84,
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: CampusColors.outline),
            child: const CircleAvatar(
              backgroundColor: CampusColors.navy,
              child: Icon(Icons.person, size: 44, color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(_name, style: t.titleLarge),
          const SizedBox(width: 6),
          const Icon(Icons.verified, size: 20, color: CampusColors.navy),
        ]),
        const SizedBox(height: 4),
        Text(_program,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: CampusColors.terracotta)),
        Text(_about, textAlign: TextAlign.center, style: t.bodySmall),
        const SizedBox(height: 14),
        Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
          ElevatedButton.icon(
            onPressed: _edit,
            icon: const Icon(Icons.edit, size: 14),
            label: const Text('Edit Profile'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(0, 38),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
          const TagPill('Pass', accent: true, icon: Icons.qr_code_2),
          const TagPill('STU-92041', icon: Icons.badge_outlined),
        ]),
        const SizedBox(height: 20),
        CampusCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.calendar_month_outlined, color: CampusColors.terracotta),
              const Spacer(),
              const TagPill('FALL 2024', accent: true),
            ]),
            const SizedBox(height: 8),
            Text('12', style: t.headlineLarge),
            Text('Meetings Attended', style: t.bodySmall),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: const LinearProgressIndicator(value: 0.75, minHeight: 6),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        CampusCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.auto_awesome, size: 16, color: CampusColors.terracotta),
              const SizedBox(width: 6),
              Text('Interests & Skills', style: t.titleSmall),
            ]),
            const SizedBox(height: 4),
            Text('Tap to highlight topics or help club mentors discover your profile.', style: t.bodySmall),
            const SizedBox(height: 12),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final i in _interests)
                Chip(
                  label: Text(i),
                  backgroundColor: CampusColors.navy,
                  side: BorderSide.none,
                  labelStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: CampusColors.onNavy),
                ),
              ActionChip(
                label: const Text('+ Add interest'),
                onPressed: _edit,
                backgroundColor: CampusColors.terracottaSoft,
                side: const BorderSide(color: CampusColors.outline),
              ),
            ]),
          ]),
        ),
        const SizedBox(height: 14),
        CampusCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.groups_2, size: 30, color: CampusColors.navy),
              const SizedBox(width: 10),
              Expanded(child: Text('Clubs & Projects', style: t.titleMedium)),
              Text('1 active', style: t.bodySmall),
            ]),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: CampusColors.surfaceTint, borderRadius: BorderRadius.circular(18)),
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: CampusColors.terracottaSoft, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.inventory_2_outlined, color: CampusColors.terracotta),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Robotics Club', style: t.titleSmall),
                    Text('Software Team • Navigation Stack', style: t.bodySmall),
                    const SizedBox(height: 4),
                    const TagPill('Member', icon: Icons.check),
                  ]),
                ),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: 14),
        CampusCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Privacy & Notification Strip', style: t.titleMedium),
            const SizedBox(height: 12),
            _switchRow(Icons.alternate_email, 'Show email to club leads',
                'Facilitates direct invitations and calendar invites', _showEmail, (v) => setState(() => _showEmail = v)),
            const SizedBox(height: 10),
            _switchRow(Icons.notifications_none, 'Campus announcements',
                'Get notified for urgent campus events and hackathons', _announcements, (v) => setState(() => _announcements = v)),
          ]),
        ),
      ],
    );
  }
}

// ───────────────────────── Small helpers ─────────────────────────

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text, style: Theme.of(context).textTheme.titleSmall),
      );
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap, this.filled = false, this.size = 36});
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;
  final double size;

  @override
  Widget build(BuildContext context) => Material(
        color: filled ? CampusColors.terracottaSoft : CampusColors.surfaceTint,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: size, height: size, child: Icon(icon, size: 18, color: CampusColors.navyText)),
        ),
      );
}
