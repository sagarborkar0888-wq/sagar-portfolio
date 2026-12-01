import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';

class ContactPrimaryCta extends StatefulWidget {
  final bool isDark;
  final void Function(String url) onLaunch;

  const ContactPrimaryCta({
    super.key,
    required this.isDark,
    required this.onLaunch,
  });

  @override
  State<ContactPrimaryCta> createState() => _ContactPrimaryCtaState();
}

class _ContactPrimaryCtaState extends State<ContactPrimaryCta> {
  bool _isPressed = false;

  static const String _startProjectMessage = '''
Project Inquiry

Hi Sagar,

I found your portfolio and I'm interested in working with you.

Project Details:
- Project Type: (App / Website / Both)
- Features Required:
- Budget:
- Timeline:

Additional Information:
(Briefly explain your idea or goal)

Looking forward to your response.

Thank you.
''';

  @override
  Widget build(BuildContext context) {
    final textColor = widget.isDark ? Colors.white : AppTheme.lightTextPrimary;

    return Column(
      children: [
        Text(
          'Ready to turn your idea into a real application?',
          textAlign: TextAlign.center,
          style: AppTheme.headingStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        const SizedBox(height: 16),
        Listener(
          onPointerDown: (_) => setState(() => _isPressed = true),
          onPointerUp: (_) => setState(() => _isPressed = false),
          onPointerCancel: (_) => setState(() => _isPressed = false),
          child: AnimatedScale(
            scale: _isPressed ? 0.98 : 1.0,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            child: ElevatedButton.icon(
              onPressed: () {
                final url =
                    '${AppConstants.whatsappBaseUrl}?text=${Uri.encodeComponent(_startProjectMessage)}';
                widget.onLaunch(url);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.actionBlue,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.arrow_forward_rounded, size: 18),
              label: Text(
                'Start a Project',
                style: AppTheme.bodyStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
