import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../utils/app_theme.dart';
import '../../widgets/glass_card.dart';
import '../../widgets/neon_button.dart';
import '../../services/firestore_service.dart';
import 'package:intl/intl.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  final FirestoreService _firestore = FirestoreService();
  final TextEditingController _ageController = TextEditingController();
  DateTime? _selectedDate;
  bool _isAdult = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final data = await _firestore.getUserData();
    if (data != null) {
      setState(() {
        _ageController.text = (data['age'] ?? '').toString();
        if (data['birthDate'] != null) {
          _selectedDate = (data['birthDate'] as dynamic).toDate();
        }
        _isAdult = data['isAdult'] ?? false;
      });
    }
  }

  Future<void> _saveData() async {
    setState(() => _isLoading = true);
    try {
      await _firestore.updateUserData({
        'age': int.tryParse(_ageController.text),
        'birthDate': _selectedDate != null ? _selectedDate : null,
        'isAdult': _isAdult,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profile updated successfully")),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppTheme.primary,
              onPrimary: Colors.white,
              surface: AppTheme.bgSurface,
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        // Auto-calculate age
        final age = DateTime.now().year - picked.year;
        _ageController.text = age.toString();
        _isAdult = age >= 18;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.bgDark,
      appBar: AppBar(
        title: Text("Personal Info", style: AppTheme.headlineLarge),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Complete your profile to unlock premium services.", 
              style: AppTheme.bodyMedium.copyWith(color: AppTheme.textMuted)),
            const SizedBox(height: 32),

            // Age Input
            Text("Your Age", style: AppTheme.labelLarge),
            const SizedBox(height: 12),
            _buildInputField(
              controller: _ageController,
              hint: "Enter your age",
              icon: Iconsax.user_tag,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),

            // Birth Date
            Text("Birth Date", style: AppTheme.labelLarge),
            const SizedBox(height: 12),
            GlassCard(
              onTap: _pickDate,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(Iconsax.calendar, color: AppTheme.primary, size: 20),
                  const SizedBox(width: 16),
                  Text(
                    _selectedDate == null 
                      ? "Select Date" 
                      : DateFormat('dd MMM, yyyy').format(_selectedDate!),
                    style: AppTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Over 18 Confirmation
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Checkbox(
                    value: _isAdult,
                    activeColor: AppTheme.primary,
                    onChanged: (val) => setState(() => _isAdult = val ?? false),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text("I confirm that I am above 18 years of age and hold a valid license.", 
                      style: AppTheme.labelSmall),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            NeonButton(
              label: _isLoading ? "Saving..." : "Save Changes",
              width: double.infinity,
              onPressed: _isLoading ? null : _saveData,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bgElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.glassBorder),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: AppTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, color: AppTheme.primary, size: 20),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }
}
