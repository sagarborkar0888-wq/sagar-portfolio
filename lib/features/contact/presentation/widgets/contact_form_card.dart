import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/helpers/ui_helper.dart';

class ContactFormCard extends StatefulWidget {
  final bool isDark;
  final void Function(String url) onLaunch;

  const ContactFormCard({
    super.key,
    required this.isDark,
    required this.onLaunch,
  });

  @override
  State<ContactFormCard> createState() => _ContactFormCardState();
}

class _ContactFormCardState extends State<ContactFormCard> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSubmitting = false;
  bool _isPressed = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitFormToWhatsApp() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      UiHelper.showSnackbar(context, 'Please fill all required fields');
      return;
    }

    setState(() => _isSubmitting = true);

    final message = '''
*New Project Inquiry*

Name: ${_nameController.text.trim()}
Email: ${_emailController.text.trim()}

Message:
${_messageController.text.trim()}

---
Sent from Portfolio App
''';

    final url =
        '${AppConstants.whatsappBaseUrl}?text=${Uri.encodeComponent(message)}';

    await Future.delayed(const Duration(milliseconds: 250));
    if (mounted) {
      setState(() => _isSubmitting = false);
      widget.onLaunch(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final cardBg = isDark ? AppTheme.darkSurface : Colors.white;
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;
    final subTextColor = isDark
        ? Colors.white60
        : AppTheme.lightTextPrimary.withValues(alpha: 0.65);
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.1)
        : Colors.black.withValues(alpha: 0.08);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.rocket_launch_outlined,
                  color: AppTheme.actionBlue,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  'Start Your Project',
                  style: AppTheme.headingStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Send your project details directly to my WhatsApp.',
              style: AppTheme.bodyStyle(color: subTextColor, fontSize: 13),
            ),
            const SizedBox(height: 18),
            _SmoothFocusField(
              isDark: isDark,
              controller: _nameController,
              hintText: 'Your Name',
              icon: Icons.person_outline,
              textInputAction: TextInputAction.next,
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            _SmoothFocusField(
              isDark: isDark,
              controller: _emailController,
              hintText: 'Your Email',
              icon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter your email';
                }
                if (!val.contains('@') || !val.contains('.')) {
                  return 'Please enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            _SmoothFocusField(
              isDark: isDark,
              controller: _messageController,
              hintText: 'Your Message',
              icon: Icons.chat_bubble_outline,
              maxLines: 4,
              textInputAction: TextInputAction.done,
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter your message';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            Listener(
              onPointerDown: (_) => setState(() => _isPressed = true),
              onPointerUp: (_) => setState(() => _isPressed = false),
              onPointerCancel: (_) => setState(() => _isPressed = false),
              child: AnimatedScale(
                scale: _isPressed ? 0.98 : 1.0,
                duration: const Duration(milliseconds: 120),
                curve: Curves.easeOut,
                child: SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton.icon(
                    onPressed: _isSubmitting ? null : _submitFormToWhatsApp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.actionBlue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    icon: _isSubmitting
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : const Icon(Icons.chat_bubble_outline, size: 17),
                    label: Text(
                      'Start Project on WhatsApp',
                      style: AppTheme.bodyStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.schedule_outlined, size: 14, color: subTextColor),
                const SizedBox(width: 6),
                Text(
                  'Usually respond within 24 hours',
                  style: AppTheme.bodyStyle(
                    color: subTextColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SmoothFocusField extends StatefulWidget {
  final bool isDark;
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final String? Function(String?) validator;

  const _SmoothFocusField({
    required this.isDark,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.maxLines = 1,
    this.keyboardType,
    required this.textInputAction,
    required this.validator,
  });

  @override
  State<_SmoothFocusField> createState() => _SmoothFocusFieldState();
}

class _SmoothFocusFieldState extends State<_SmoothFocusField> {
  final FocusNode _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (mounted && _focused != _focusNode.hasFocus) {
      setState(() => _focused = _focusNode.hasFocus);
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final textColor = isDark ? Colors.white : AppTheme.lightTextPrimary;
    final hintColor = isDark
        ? Colors.white38
        : AppTheme.lightTextPrimary.withValues(alpha: 0.45);
    final baseBorderColor = isDark
        ? Colors.white.withValues(alpha: 0.12)
        : Colors.black.withValues(alpha: 0.12);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.03)
            : Colors.black.withValues(alpha: 0.02),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: _focused ? AppTheme.actionBlue : baseBorderColor,
          width: _focused ? 1.5 : 1.0,
        ),
      ),
      child: TextFormField(
        focusNode: _focusNode,
        controller: widget.controller,
        style: AppTheme.bodyStyle(color: textColor, fontSize: 13.5),
        maxLines: widget.maxLines,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        validator: widget.validator,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: AppTheme.bodyStyle(color: hintColor, fontSize: 13),
          prefixIcon: Icon(widget.icon, color: AppTheme.actionBlue, size: 18),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
        ),
      ),
    );
  }
}
