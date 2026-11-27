import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';

class CampusConnectLogo extends StatelessWidget {
  const CampusConnectLogo({
    super.key,
    required this.size,
    this.showWordmark = false,
  });

  final double size;
  final bool showWordmark;

  @override
  Widget build(BuildContext context) {
    const logoBlue = Color(0xFF293FB4);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(size * 0.045),
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: logoBlue, width: size * 0.018),
            borderRadius: BorderRadius.circular(size * 0.22),
          ),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: logoBlue,
              border: Border.all(
                color: const Color(0xFF91A2F0),
                width: size > 40 ? 1.5 : 0.8,
              ),
              borderRadius: BorderRadius.circular(size * 0.18),
            ),
            child: Text(
              'W',
              style: TextStyle(
                color: AppColors.white,
                fontSize: size * 0.58,
                height: 0.9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
        if (showWordmark) ...[
          SizedBox(height: size * 0.07),
          Text(
            'WTCC',
            style: TextStyle(
              color: logoBlue,
              fontSize: size * 0.23,
              height: 1,
              fontWeight: FontWeight.w900,
              letterSpacing: size * 0.012,
            ),
          ),
          SizedBox(height: size * 0.035),
          Text(
            'SINCE 2026',
            style: TextStyle(
              color: const Color(0xFF9695A0),
              fontSize: size * 0.105,
              height: 1,
              fontWeight: FontWeight.w700,
              letterSpacing: size * 0.018,
            ),
          ),
        ],
      ],
    );
  }
}
