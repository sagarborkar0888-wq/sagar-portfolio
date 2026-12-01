import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';

class ContactInfoCard extends StatelessWidget {
  final bool isDark;
  final void Function(String url) onLaunch;

  const ContactInfoCard({
    super.key,
    required this.isDark,
    required this.onLaunch,
  });

  static const String _whatsappUrl =
      '${AppConstants.whatsappBaseUrl}?text=Project%20Inquiry%0A%0AHi%20Sagar%2C%20I%20would%20like%20to%20discuss%20a%20project.';

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;
    final subTextColor = isDark
        ? Colors.white60
        : AppTheme.lightTextPrimary.withValues(alpha: 0.65);
    final dividerColor = isDark
        ? Colors.white.withValues(alpha: 0.08)
        : Colors.black.withValues(alpha: 0.08);
    final iconBoxBorder = isDark
        ? Colors.white.withValues(alpha: 0.14)
        : Colors.black.withValues(alpha: 0.12);

    final directItems = [
      (
        icon: Icons.chat_outlined,
        label: 'WhatsApp',
        value: '+91 8788357452',
        url: _whatsappUrl,
      ),
      (
        icon: Icons.mail_outline,
        label: 'Email',
        value: AppConstants.emailAddress,
        url: 'mailto:${AppConstants.emailAddress}',
      ),
      (
        icon: Icons.call_outlined,
        label: 'Phone',
        value: AppConstants.phoneTel,
        url: 'tel:${AppConstants.phoneTel}',
      ),
      (
        icon: Icons.location_on_outlined,
        label: 'Location',
        value: 'India • Mon to Sat, IST',
        url: null,
      ),
    ];

    final socialItems = [
      (
        icon: Icons.camera_alt_outlined,
        label: 'Instagram',
        url: AppConstants.instagramUrl,
      ),
      (
        icon: Icons.work_outline,
        label: 'LinkedIn',
        url: AppConstants.linkedinUrl,
      ),
      (
        icon: Icons.facebook,
        label: 'Facebook',
        url: AppConstants.facebookUrl,
      ),
      (
        icon: Icons.code,
        label: 'GitHub',
        url: AppConstants.githubUrl,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: dividerColor, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Direct Contact',
            style: AppTheme.headingStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          for (int i = 0; i < directItems.length; i++) ...[
            _HoverLiftRow(
              enabled: directItems[i].url != null,
              onTap: directItems[i].url != null
                  ? () => onLaunch(directItems[i].url!)
                  : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    _IconSquareBox(
                      icon: directItems[i].icon,
                      borderColor: iconBoxBorder,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            directItems[i].label,
                            style: AppTheme.bodyStyle(
                              fontSize: 11,
                              color: subTextColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            directItems[i].value,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.bodyStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: directItems[i].url != null
                                  ? AppTheme.actionBlue
                                  : textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (directItems[i].url != null)
                      Icon(
                        Icons.arrow_outward,
                        size: 16,
                        color: subTextColor,
                      ),
                  ],
                ),
              ),
            ),
            if (i < directItems.length - 1)
              Divider(height: 1, thickness: 1, color: dividerColor),
          ],
          const SizedBox(height: 22),
          Text(
            'Social',
            style: AppTheme.headingStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          for (int i = 0; i < socialItems.length; i++) ...[
            _HoverLiftRow(
              enabled: true,
              onTap: () => onLaunch(socialItems[i].url),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Row(
                  children: [
                    _IconSquareBox(
                      icon: socialItems[i].icon,
                      borderColor: iconBoxBorder,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        socialItems[i].label,
                        style: AppTheme.bodyStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: textColor,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_outward, size: 16, color: subTextColor),
                  ],
                ),
              ),
            ),
            if (i < socialItems.length - 1)
              Divider(height: 1, thickness: 1, color: dividerColor),
          ],
        ],
      ),
    );
  }
}

class _IconSquareBox extends StatelessWidget {
  final IconData icon;
  final Color borderColor;

  const _IconSquareBox({required this.icon, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Icon(icon, color: AppTheme.actionBlue, size: 18),
    );
  }
}

class _HoverLiftRow extends StatefulWidget {
  final bool enabled;
  final VoidCallback? onTap;
  final Widget child;

  const _HoverLiftRow({
    required this.enabled,
    required this.onTap,
    required this.child,
  });

  @override
  State<_HoverLiftRow> createState() => _HoverLiftRowState();
}

class _HoverLiftRowState extends State<_HoverLiftRow> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hovered ? -2.5 : 0.0, 0),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(8),
          child: widget.child,
        ),
      ),
    );
  }
}
