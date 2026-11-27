import 'package:material_ui/material_ui.dart';

class ClubModel {
  const ClubModel({
    required this.id,
    required this.name,
    required this.category,
    required this.type,
    required this.description,
    required this.coverImageUrl,
    required this.members,
    required this.meetingTime,
    required this.meetingLocation,
    required this.teamSummary,
    required this.teamAvailability,
    required this.aboutOrganization,
    required this.icon,
    required this.color,
    required this.iconColor,
  });

  final String id;
  final String name;
  final String category;
  final String type;
  final String description;
  final String coverImageUrl;
  final int members;
  final String meetingTime;
  final String meetingLocation;
  final String teamSummary;
  final String teamAvailability;
  final String aboutOrganization;
  final IconData icon;
  final Color color;
  final Color iconColor;
}
