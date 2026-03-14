import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dashboard_screen.dart';
import 'app_colors.dart';
import 'user_data.dart';

class SetupAssistantScreen extends StatefulWidget {
  const SetupAssistantScreen({super.key});

  @override
  State<SetupAssistantScreen> createState() => _SetupAssistantScreenState();
}

class _SetupAssistantScreenState extends State<SetupAssistantScreen> {
  // 0 = Quick Setup, 1 = Manual Entry
  int? _expandedIndex;
  
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController(text: UserData.userName);
  final _emailController = TextEditingController(text: UserData.email);
  final _businessNameController = TextEditingController(text: UserData.businessName);
  final _categoryController = TextEditingController(text: UserData.category);
  final _aboutController = TextEditingController(text: UserData.about);
  final _phoneController = TextEditingController(text: UserData.phoneNumber);
  final _addressController = TextEditingController(text: UserData.address);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _businessNameController.dispose();
    _categoryController.dispose();
    _aboutController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.setupBackground,
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Set Up Your AI\nReceptionist',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                          color: AppColors.setupTitle,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Help us understand your business so our AI\ncan represent you perfectly',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.setupSubtitle,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 32),

                      /// Options
                      Column(
                        children: [
                          SetupOptionCard(
                            isExpanded: _expandedIndex == 0,
                            icon: Icons.auto_awesome,
                            iconBackground: AppColors.primaryBlue,
                            iconColor: Colors.white,
                            title: 'Quick Setup',
                            description:
                                'Paste your website or social media links and let AI extract your business information automatically',
                            isHighlighted: _expandedIndex == 0,
                            expandedContent: _buildQuickSetupForm(),
                            onTap: () {
                              setState(() {
                                _expandedIndex = _expandedIndex == 0 ? null : 0;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          SetupOptionCard(
                            isExpanded: _expandedIndex == 1,
                            icon: Icons.description_outlined,
                            iconBackground: AppColors.setupIconGreyBg,
                            iconColor: AppColors.setupIconGrey,
                            title: 'Manual Entry',
                            description:
                                'Fill out a form with your business details, services, and frequently asked questions',
                            isHighlighted: _expandedIndex == 1,
                            expandedContent: _buildManualEntryForm(),
                            onTap: () {
                              setState(() {
                                _expandedIndex = _expandedIndex == 1 ? null : 1;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// Help icon bottom-right
          Positioned(
            right: 20,
            bottom: 24,
            child: Material(
              color: Colors.white.withValues(alpha: 0.9),
              shape: const CircleBorder(),
              elevation: 4,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {},
                child: const Padding(
                  padding: EdgeInsets.all(10),
                  child: Icon(
                    Icons.help_outline,
                    color: AppColors.textMedium,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickSetupForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        const Text(
          'Automatic Information\nExtraction',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Paste your website or social media links below. Our AI will automatically extract your business information.',
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textMedium,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 24),

        _buildTextFieldWithIcon('Website URL', Icons.link, 'https://yourwebsite.com'),
        const SizedBox(height: 16),
        _buildTextFieldWithIcon('Instagram (Optional)', Icons.camera_alt_outlined, 'https://instagram.com/yourbusiness'),
        const SizedBox(height: 16),
        _buildTextFieldWithIcon('Facebook (Optional)', Icons.facebook, 'https://facebook.com/yourbusiness'),
        const SizedBox(height: 16),
        _buildTextFieldWithIcon('LinkedIn (Optional)', Icons.work_outline, 'https://linkedin.com/company/yourbusin...'),
        const SizedBox(height: 24),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.pageIndigo, AppColors.pageMagenta],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const DashboardScreen()),
                );
              },
              child: const Text(
                'Extract Business Information',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextFieldWithIcon(String label, IconData icon, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppColors.textMuted),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.textMutedLight),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildManualEntryForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const Text(
            'Business Information',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 20),

          _buildTextField('Your Name', 'John Doe', isRequired: true, controller: _nameController),
          const SizedBox(height: 16),
        _buildTextField('Business Name', 'Acme Consulting', isRequired: true, controller: _businessNameController),
        const SizedBox(height: 16),
        
        // Business Category Dropdown mock
        _buildTextField('Business Category', 'Select a category', isRequired: true, suffixIcon: Icons.keyboard_arrow_down, controller: _categoryController),
        const SizedBox(height: 16),

        _buildTextField('About Your Business', 'Tell us about your business, what you\ndo, and what makes you unique...', isRequired: true, maxLines: 4, controller: _aboutController),
        const SizedBox(height: 16),

        _buildTextField('Email', 'contact@yourbusiness.com', isRequired: true, isEmail: true, controller: _emailController),
        const SizedBox(height: 16),
        
        _buildTextField('Phone Number', '+1 (555) 123-4567', isRequired: true, controller: _phoneController),
        const SizedBox(height: 16),

        _buildTextField('Business Address', '123 Main Street, City, State, ZIP', controller: _addressController),
        const SizedBox(height: 16),

        _buildTextField('Services Offered', 'List your main services or products,\nseparated by commas (e.g., Haircuts,\nColoring, Styling)', isRequired: true, maxLines: 3),
        const SizedBox(height: 16),

        _buildTextField('Pricing Information', 'Describe your pricing structure or\ntypical price ranges...', maxLines: 3),
        const SizedBox(height: 16),

        _buildTextField('Business Hours', 'Monday - Friday: 9:00 AM - 6:00 PM\nSaturday: 10:00 AM - 4:00 PM\nSunday: Closed', isRequired: true, maxLines: 3),
        const SizedBox(height: 24),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Frequently Asked Questions',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textDark,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.setupIconBlueBg,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: const [
                  Icon(Icons.add, size: 16, color: AppColors.setupIconBlue),
                  SizedBox(width: 4),
                  Text(
                    'Add FAQ',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.setupIconBlue,
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                UserData.userName = _nameController.text;
                UserData.email = _emailController.text;
                UserData.businessName = _businessNameController.text;
                UserData.category = _categoryController.text;
                UserData.about = _aboutController.text;
                UserData.phoneNumber = _phoneController.text;
                UserData.address = _addressController.text;
                
                // Fetch API as requested
                try {
                  final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/todos/1'));
                  if (response.statusCode == 200) {
                    final json = jsonDecode(response.body);
                    debugPrint('API Response: $json');
                  }
                } catch (e) {
                  debugPrint('API Error: $e');
                }

                if (mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const DashboardScreen()),
                  );
                }
              }
            },
            child: const Text(
              'Complete Setup',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

  Widget _buildTextField(String label, String hint, {bool isRequired = false, bool isEmail = false, int maxLines = 1, IconData? suffixIcon, TextEditingController? controller}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.textDark,
              ),
            ),
            if (isRequired)
              const Text(
                ' *',
                style: TextStyle(color: Colors.red, fontSize: 14),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: (value) {
            if (isRequired && (value == null || value.trim().isEmpty)) {
              return 'This field is required';
            }
            if (isEmail && value != null) {
              if (!value.contains('@') || !value.contains('.com')) {
                return 'Please enter a valid email address';
              }
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.textMutedLight),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: AppColors.textDark) : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.primaryBlue, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 1.0),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

class SetupOptionCard extends StatelessWidget {
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String description;
  final bool isHighlighted;
  final bool isExpanded;
  final Widget? expandedContent;
  final VoidCallback onTap;

  const SetupOptionCard({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.isHighlighted,
    required this.isExpanded,
    this.expandedContent,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor =
        isHighlighted ? AppColors.primaryBlue : Colors.transparent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: borderColor,
          width: isHighlighted ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: iconBackground,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(icon, color: iconColor, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 2),
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            description,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.textMuted,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
                
                // Expanded Content Form
                if (isExpanded && expandedContent != null)
                  expandedContent!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
