import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../models/club_model.dart';

class ClubDetailsScreen extends StatefulWidget {
  const ClubDetailsScreen({super.key, required this.club});

  final ClubModel club;

  @override
  State<ClubDetailsScreen> createState() => _ClubDetailsScreenState();
}

class _ClubDetailsScreenState extends State<ClubDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _coverEntrance;
  late final Animation<double> _titleEntrance;
  late final Animation<double> _membersEntrance;
  late final Animation<double> _meetingEntrance;
  late final Animation<double> _teamsEntrance;
  late final Animation<double> _aboutEntrance;
  late final Animation<double> _joinEntrance;

  bool _requestSubmitted = false;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _coverEntrance = _entrance(0, 0.55);
    _titleEntrance = _entrance(0.08, 0.62);
    _membersEntrance = _entrance(0.16, 0.7);
    _meetingEntrance = _entrance(0.24, 0.78);
    _teamsEntrance = _entrance(0.32, 0.86);
    _aboutEntrance = _entrance(0.4, 0.96);
    _joinEntrance = _entrance(0.52, 1);
    _entranceController.forward();
  }

  Animation<double> _entrance(double begin, double end) => CurvedAnimation(
    parent: _entranceController,
    curve: Interval(begin, end, curve: Curves.easeOutCubic),
  );

  Widget _reveal(Animation<double> animation, Widget child) {
    final slide = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(animation);
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(position: slide, child: child),
    );
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final club = widget.club;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Club Details'),
        backgroundColor: AppColors.background,
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            _reveal(
              _coverEntrance,
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: AspectRatio(
                  aspectRatio: 1.65,
                  child: Image.network(
                    club.coverImageUrl,
                    key: ValueKey('club-cover-${club.id}'),
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        color: club.color,
                        alignment: Alignment.center,
                        child: Icon(club.icon, size: 64, color: club.iconColor),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: club.color,
                      child: Icon(club.icon, size: 64, color: club.iconColor),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            _reveal(
              _titleEntrance,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          club.name,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Save club',
                        onPressed: () {},
                        icon: const Icon(Icons.bookmark_border),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${club.category} · ${club.type}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _reveal(
                    _membersEntrance,
                    _statCard(
                      icon: Icons.people_outline,
                      value: '${club.members}',
                      label: 'Active Members',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _reveal(
                    _meetingEntrance,
                    _statCard(
                      icon: Icons.event_available_outlined,
                      value: club.meetingTime,
                      label: club.meetingLocation,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _reveal(
                    _teamsEntrance,
                    _statCard(
                      icon: Icons.hub_outlined,
                      value: club.teamSummary,
                      label: club.teamAvailability,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _reveal(
              _aboutEntrance,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About the Organization',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.outline),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      club.aboutOrganization,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        height: 1.5,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _reveal(
              _joinEntrance,
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.outline),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.event_available_outlined,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'New members are welcome. Requests are reviewed by club leaders.',
                            style: TextStyle(color: AppColors.textPrimary),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: _requestSubmitted
                        ? null
                        : () => setState(() => _requestSubmitted = true),
                    icon: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      transitionBuilder: (child, animation) =>
                          ScaleTransition(scale: animation, child: child),
                      child: Icon(
                        _requestSubmitted
                            ? Icons.schedule
                            : Icons.group_add_outlined,
                        key: ValueKey(_requestSubmitted),
                      ),
                    ),
                    label: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 240),
                      transitionBuilder: (child, animation) =>
                          FadeTransition(opacity: animation, child: child),
                      child: Text(
                        _requestSubmitted
                            ? 'Request submitted'
                            : 'Request to join',
                        key: ValueKey('request-label-$_requestSubmitted'),
                      ),
                    ),
                  ),
                  if (_requestSubmitted) ...[
                    const SizedBox(height: 8),
                    const Text(
                      'Pending review',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 116),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.lavender,
            child: Icon(icon, size: 15, color: AppColors.primary),
          ),
          const SizedBox(height: 7),
          Text(
            value,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              height: 1.1,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
              height: 1.15,
            ),
          ),
        ],
      ),
    );
  }
}
