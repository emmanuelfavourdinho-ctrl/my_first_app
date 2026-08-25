import 'package:flutter/material.dart';

import '../models/connect_user_profile.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';
import '../theme/connect_colors.dart';
import '../widgets/connect_button.dart';
import '../widgets/connect_text_field.dart';
import '../widgets/connect_wordmark.dart';

/// Where a user fills in their own provider/discovery details —
/// profession, bio, location, skills, availability.
///
/// Two modes:
/// - [isOnboarding] true: shown by [AuthGate] right after signup,
///   before the user sees the rest of the app. No back button — the
///   whole point is the profile isn't usable yet without this.
/// - [isOnboarding] false: reached from the Profile tab to edit an
///   already-complete profile. Has a back button; pops on save.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({
    super.key,
    required this.uid,
    this.profile,
    this.isOnboarding = false,
  });

  final String uid;
  final ConnectUserProfile? profile;
  final bool isOnboarding;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _professionController;
  late final TextEditingController _bioController;
  late final TextEditingController _locationController;
  late final TextEditingController _skillsController;
  late bool _availableNow;

  final _profileService = ProfileService();
  bool _saving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    final p = widget.profile;
    _nameController = TextEditingController(text: p?.name ?? '');
    _professionController = TextEditingController(text: p?.profession ?? '');
    _bioController = TextEditingController(text: p?.bio ?? '');
    _locationController = TextEditingController(text: p?.location ?? '');
    _skillsController = TextEditingController(text: p?.skills.join(', ') ?? '');
    _availableNow = p?.availableNow ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _professionController.dispose();
    _bioController.dispose();
    _locationController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter your name';
    return null;
  }

  Future<void> _handleSave() async {
    setState(() => _errorMessage = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _saving = true);
    try {
      final skills = _skillsController.text
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();

      await _profileService.saveProfileDetails(
        uid: widget.uid,
        name: _nameController.text,
        profession: _professionController.text,
        bio: _bioController.text,
        location: _locationController.text,
        skills: skills,
        availableNow: _availableNow,
      );

      if (!mounted) return;
      if (widget.isOnboarding) {
        // No manual navigation — AuthGate is watching this profile and
        // swaps to RootShell automatically once profileComplete is true.
      } else {
        Navigator.of(context).maybePop();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Couldn\'t save your profile: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!widget.isOnboarding)
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: Icon(Icons.arrow_back_rounded, color: colors.textPrimary),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                const SizedBox(height: 12),
                const ConnectWordmark(fontSize: 22),
                const SizedBox(height: 10),
                Text(
                  widget.isOnboarding
                      ? "Let's set up your profile so people can discover you on Connect."
                      : 'Edit your profile',
                  style: textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),

                ConnectTextField(
                  label: 'Full name',
                  hint: 'e.g. Ayuk Divine',
                  controller: _nameController,
                  validator: _validateName,
                ),
                const SizedBox(height: 18),
                ConnectTextField(
                  label: 'Profession or skill (optional)',
                  hint: 'e.g. Plumber, Hair Stylist, Maths Tutor',
                  controller: _professionController,
                ),
                const SizedBox(height: 18),
                ConnectTextField(
                  label: 'About you (optional)',
                  hint: 'A short line about what you do',
                  controller: _bioController,
                  maxLines: 3,
                ),
                const SizedBox(height: 18),
                ConnectTextField(
                  label: 'Location (optional)',
                  hint: 'e.g. Buea',
                  controller: _locationController,
                ),
                const SizedBox(height: 18),
                ConnectTextField(
                  label: 'Skills or services (optional, comma separated)',
                  hint: 'e.g. Pipe repair, Installations, Emergency callout',
                  controller: _skillsController,
                ),
                const SizedBox(height: 18),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  decoration: BoxDecoration(
                    color: colors.surfaceMuted,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: colors.border),
                  ),
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _availableNow,
                    onChanged: (v) => setState(() => _availableNow = v),
                    activeColor: colors.primary,
                    title: Text('Available now', style: textTheme.titleMedium),
                    subtitle: Text(
                      'Show people you can be reached right now',
                      style: textTheme.bodySmall?.copyWith(color: colors.textSecondary),
                    ),
                  ),
                ),

                if (_errorMessage != null) ...[
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: colors.error.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(_errorMessage!, style: textTheme.bodySmall?.copyWith(color: colors.error)),
                  ),
                ],

                const SizedBox(height: 26),
                ConnectButton(
                  label: widget.isOnboarding ? 'Finish setup' : 'Save changes',
                  onPressed: _handleSave,
                  loading: _saving,
                ),

                if (widget.isOnboarding) ...[
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () => AuthService().signOut(),
                      child: const Text('Sign out'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
