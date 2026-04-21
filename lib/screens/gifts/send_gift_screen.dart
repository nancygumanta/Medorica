import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../providers/data_providers.dart';

class SendGiftScreen extends ConsumerStatefulWidget {
  const SendGiftScreen({super.key});

  @override
  ConsumerState<SendGiftScreen> createState() => _SendGiftScreenState();
}

class _SendGiftScreenState extends ConsumerState<SendGiftScreen> {
  String? _selectedDoctor;
  DateTime? _selectedDate;
  String? _selectedOccasion;
  String? _selectedGiftItem;
  final TextEditingController _remarksController = TextEditingController();

  final List<String> _occasions = ['Birthday', 'Anniversary', 'Festival', 'Clinic Opening', 'Other'];
  final List<String> _giftItems = ['Pen Set', 'Coffee Mug', 'Medical Diary', 'Stethoscope', 'Flowers'];

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_selectedDoctor == null || _selectedDate == null || _selectedOccasion == null || _selectedGiftItem == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please fill all mandatory fields', style: GoogleFonts.inter()),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    // Success
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Gift sent successfully!', style: GoogleFonts.inter()),
        backgroundColor: Colors.green,
      ),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    // Get doctors from provider
    final doctors = ref.watch(doctorsProvider);
    final doctorNames = doctors.map((d) => d.name).toSet().toList(); // unique names

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16.0, top: 8.0, bottom: 8.0),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary),
            ),
            child: IconButton(
              icon: const Icon(LucideIcons.chevronLeft, color: AppColors.primary, size: 20),
              onPressed: () => context.pop(),
              padding: EdgeInsets.zero,
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Send Gift',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
                letterSpacing: -0.5,
              ),
            ),
            Text(
              'Send Gift to Doctor',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    _buildDoctorDropdown(doctorNames),
                    const SizedBox(height: 16),
                    _buildDatePicker(),
                    const SizedBox(height: 16),
                    _buildDropdown('Occasion', LucideIcons.star, _occasions, _selectedOccasion, (val) {
                      setState(() => _selectedOccasion = val);
                    }),
                    const SizedBox(height: 16),
                    _buildDropdown('Gift Item', LucideIcons.gift, _giftItems, _selectedGiftItem, (val) {
                      setState(() => _selectedGiftItem = val);
                    }),
                    const SizedBox(height: 16),
                    _buildRemarksField(),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              color: AppColors.background,
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryLight,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Send Gift',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBase(String title, IconData icon, Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.textPrimary),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildDoctorDropdown(List<String> items) {
    return _buildCardBase(
      'Select Doctor',
      LucideIcons.user,
      DropdownButtonFormField<String>(
        value: _selectedDoctor,
        items: items.map((doc) => DropdownMenuItem(value: doc, child: Text(doc))).toList(),
        onChanged: (val) => setState(() => _selectedDoctor = val),
        decoration: _inputDecoration('Select Doctor'),
        style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14),
      ),
    );
  }

  Widget _buildDropdown(String title, IconData icon, List<String> items, String? selectedValue, ValueChanged<String?> onChanged) {
    return _buildCardBase(
      title,
      icon,
      DropdownButtonFormField<String>(
        value: selectedValue,
        items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        onChanged: onChanged,
        decoration: _inputDecoration('Select $title'),
        style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14),
      ),
    );
  }

  Widget _buildDatePicker() {
    return _buildCardBase(
      'Gift Date',
      LucideIcons.calendar,
      InkWell(
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: _selectedDate ?? DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (picked != null) {
            setState(() => _selectedDate = picked);
          }
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                _selectedDate != null ? "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}" : 'Select Date',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: _selectedDate != null ? AppColors.textPrimary : AppColors.textSecondary,
                ),
              ),
              const Icon(LucideIcons.calendar, color: AppColors.textSecondary, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRemarksField() {
    return _buildCardBase(
      'Remarks',
      LucideIcons.messageSquare,
      TextField(
        controller: _remarksController,
        maxLines: 4,
        decoration: _inputDecoration('Add any remarks...').copyWith(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 14),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 14),
      filled: true,
      fillColor: AppColors.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.primary),
      ),
    );
  }
}
