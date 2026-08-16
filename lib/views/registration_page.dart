import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../controllers/attendance_controller.dart';
import '../themes/app_theme.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';
import 'registration_success_page.dart';

class RegistrationPage extends StatefulWidget {
  final AttendanceController controller;

  const RegistrationPage({
    super.key,
    required this.controller,
  });

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();

  String? _selectedChurchGroup;

  final List<String> _churchGroups = [
    'Youth Ministry',
    'Choir',
    "Men's Fellowship",
    "Women's Fellowship",
    'Media Team',
    'Ushering Team',
    'Sunday School',
    'Other',
  ];

  void _registerAttendee() {
    FocusScope.of(context).unfocus();

    if (_formKey.currentState!.validate()) {
      final attendee = widget.controller.registerAttendee(
        name: _nameController.text.trim(),
        churchGroup: _selectedChurchGroup!,
        contactNumber: _contactController.text.trim(),
      );

      _nameController.clear();
      _contactController.clear();

      setState(() {
        _selectedChurchGroup = null;
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RegistrationSuccessPage(
            attendee: attendee,
            controller: widget.controller,
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 18,
                ),
                child: Form(
                  key: _formKey,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppTheme.warmWhite,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomTextField(
                          controller: _nameController,
                          label: 'Full Name',
                          hintText: 'Enter your full name',
                          icon: Icons.person_outline,
                          validator: Validators.validateName,
                          textCapitalization: TextCapitalization.words,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-Z\s]'),
                            ),
                          ],
                        ),

                        const SizedBox(height: 22),

                        _buildChurchGroupDropdown(),

                        const SizedBox(height: 22),

                        CustomTextField(
                          controller: _contactController,
                          label: 'Contact Number',
                          hintText: 'Enter your contact number',
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                          validator: Validators.validateContact,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(10),
                          ],
                        ),

                        const SizedBox(height: 22),

                        _buildInformationCard(),
                      ],
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  30,
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _registerAttendee,
                    icon: const Icon(
                      Icons.person_add_alt_1_rounded,
                    ),
                    label: const Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGreen,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        25,
        28,
        25,
        30,
      ),
      decoration: const BoxDecoration(
        color: AppTheme.warmWhite,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(45),
          bottomRight: Radius.circular(45),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: AppTheme.softGreen,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.church_rounded,
              color: AppTheme.gold,
              size: 36,
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Church Programme',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppTheme.darkGreen,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Attendance Registration',
            style: TextStyle(
              color: AppTheme.gold,
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 16),

          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.eco_outlined,
                color: AppTheme.primaryGreen,
                size: 18,
              ),
              SizedBox(width: 6),
              Text(
                'Together in Faith, Stronger in Community.',
                style: TextStyle(
                  color: AppTheme.textGrey,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChurchGroupDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Church Group',
          style: TextStyle(
            color: AppTheme.primaryGreen,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 8),

        DropdownButtonFormField<String>(
          value: _selectedChurchGroup,
          validator: Validators.validateChurchGroup,
          hint: const Text(
            'Select your church group',
            style: TextStyle(
              color: AppTheme.textGrey,
              fontSize: 14,
            ),
          ),
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
          ),
          decoration: InputDecoration(
            prefixIcon: const Icon(
              Icons.groups_2_outlined,
              color: AppTheme.textGrey,
            ),
            filled: true,
            fillColor: AppTheme.warmWhite,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.grey.shade300,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(
                color: Colors.grey.shade300,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: AppTheme.primaryGreen,
                width: 1.5,
              ),
            ),
          ),
          items: _churchGroups.map((group) {
            return DropdownMenuItem<String>(
              value: group,
              child: Text(group),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              _selectedChurchGroup = value;
            });
          },
        ),
      ],
    );
  }

  Widget _buildInformationCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.softGreen,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppTheme.primaryGreen,
          ),

          SizedBox(width: 10),

          Expanded(
            child: Text(
              'Please enter your details to attend the special programme.',
              style: TextStyle(
                color: AppTheme.primaryGreen,
                height: 1.4,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}