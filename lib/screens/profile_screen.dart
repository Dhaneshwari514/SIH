import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Student profile data
  final _formKey = GlobalKey<FormState>();
  bool _isEditing = false;
  
  // Form fields
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _classController;
  late TextEditingController _ageController;
  late TextEditingController _schoolController;
  String _selectedLanguage = 'English';
  
  @override
  void initState() {
    super.initState();
    // Initialize with dummy data (in real app, this would come from authentication)
    _nameController = TextEditingController(text: 'User\'s Name');
    _emailController = TextEditingController(text: 'student@example.com');
    _classController = TextEditingController(text: 'Class 8');
    _ageController = TextEditingController(text: '13');
    _schoolController = TextEditingController(text: 'ABC School');
  }
  
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _classController.dispose();
    _ageController.dispose();
    _schoolController.dispose();
    super.dispose();
  }
  


  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final bool isSmallScreen = width < 400;
    
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(isSmallScreen ? 8.0 : (isMobile ? 12.0 : 24.0)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile header
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                        Text(
                          'My Profile', 
                          style: TextStyle(fontSize: isSmallScreen ? 18 : (isMobile ? 20 : 24), fontWeight: FontWeight.w800)
                        ),
                      ],
                    ),
                    _buildEditButton(),
                  ],
                ),
              ),
              
              SizedBox(height: isSmallScreen ? 12 : 16),
              
              // Profile picture and basic info
              _buildProfileHeader(isMobile, isSmallScreen),
              
              SizedBox(height: isSmallScreen ? 20 : 32),
              
              // Profile form
              _buildProfileForm(isMobile, isSmallScreen, _isEditing, (value) {
                setState(() {
                  _selectedLanguage = value;
                });
              }),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildEditButton() {
    return ElevatedButton.icon(
      onPressed: () {
        setState(() {
          if (_isEditing) {
            // Save the form
            if (_formKey.currentState!.validate()) {
              _isEditing = false;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated successfully')),
              );
            }
          } else {
            _isEditing = true;
          }
        });
      },
      icon: Icon(_isEditing ? Icons.save : Icons.edit),
      label: Text(_isEditing ? 'Save' : 'Edit Profile'),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF649FFF),
        foregroundColor: Colors.white,
      ),
    );
  }
  
  Widget _buildProfileHeader(bool isMobile, bool isSmallScreen) {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 12, offset: Offset(0, 6))],
            ),
            child: CircleAvatar(
              radius: isSmallScreen ? 40 : (isMobile ? 50 : 60),
              backgroundImage: AssetImage('assets/images/avatar.png'),
              backgroundColor: const Color(0xFFF1F5F9),
            ),
          ),
          const SizedBox(height: 16),
          if (!_isEditing) ...[  
            Text(
              _nameController.text,
              style: TextStyle(fontSize: isSmallScreen ? 18 : (isMobile ? 20 : 24), fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text(
              _emailController.text,
              style: TextStyle(fontSize: isSmallScreen ? 12 : (isMobile ? 14 : 16), color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
  
  Widget _buildProfileForm(bool isMobile, bool isSmallScreen, bool isEditing, Function(String) onLanguageChanged) {
    final selectedLanguage = _selectedLanguage; // Get the current value
    
    return Form(
      key: _formKey,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(isSmallScreen ? 12 : (isMobile ? 16 : 24)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(isSmallScreen ? 12 : 16),
          boxShadow: const [BoxShadow(color: Color(0x0F000000), blurRadius: 14, offset: Offset(0, 8))],
          border: Border.all(color: const Color(0xFFE6EAF2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personal Information',
              style: TextStyle(fontSize: isSmallScreen ? 14 : (isMobile ? 16 : 18), fontWeight: FontWeight.w700),
            ),
            SizedBox(height: isSmallScreen ? 16 : 24),
            
            // Name field
            _buildTextField(
              label: 'Full Name',
              controller: _nameController,
              enabled: _isEditing,
              isSmallScreen: isSmallScreen,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            
            SizedBox(height: isSmallScreen ? 12 : 16),
            
            // Email field
            _buildTextField(
              label: 'Email',
              controller: _emailController,
              enabled: _isEditing,
              isSmallScreen: isSmallScreen,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                if (!value.contains('@')) {
                  return 'Please enter a valid email';
                }
                return null;
              },
            ),
            
            SizedBox(height: isSmallScreen ? 12 : 16),
            
            // Class field
            _buildTextField(
              label: 'Class',
              controller: _classController,
              enabled: _isEditing,
              isSmallScreen: isSmallScreen,
            ),
            
            SizedBox(height: isSmallScreen ? 12 : 16),
            
            // Age field
            _buildTextField(
              label: 'Age',
              controller: _ageController,
              enabled: _isEditing,
              isSmallScreen: isSmallScreen,
              keyboardType: TextInputType.number,
            ),
            
            SizedBox(height: isSmallScreen ? 12 : 16),
            
            // School field
            _buildTextField(
              label: 'School',
              controller: _schoolController,
              enabled: _isEditing,
              isSmallScreen: isSmallScreen,
            ),
            
            SizedBox(height: isSmallScreen ? 12 : 16),
            
            // Language dropdown
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Language', style: TextStyle(fontWeight: FontWeight.w500)),
                SizedBox(height: isSmallScreen ? 6 : 8),
                isEditing
                  ? DropdownButtonFormField<String>(
                      value: selectedLanguage,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(isSmallScreen ? 6 : 8),
                          borderSide: BorderSide(color: Colors.grey[300]!),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: isSmallScreen ? 12 : 16, 
                          vertical: isSmallScreen ? 10 : 12
                        ),
                      ),
                      items: ['English', 'Hindi', 'Spanish', 'French', 'German', 'Chinese', 'Japanese', 'Arabic']
                          .map((language) => DropdownMenuItem(
                                value: language,
                                child: Text(language, style: TextStyle(fontSize: isSmallScreen ? 14 : 16)),
                              ))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) {
                          onLanguageChanged(value);
                        }
                      },
                    )
                  : Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isSmallScreen ? 12 : 16, 
                        vertical: isSmallScreen ? 10 : 12
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey[200]!),
                        borderRadius: BorderRadius.circular(isSmallScreen ? 6 : 8),
                        color: Colors.grey[100],
                      ),
                      width: double.infinity,
                      child: Text(selectedLanguage, style: TextStyle(fontSize: isSmallScreen ? 14 : 16)),
                    ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool enabled = true,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    bool isSmallScreen = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: isSmallScreen ? 13 : 14
          )
        ),
        SizedBox(height: isSmallScreen ? 6 : 8),
        TextFormField(
          controller: controller,
          enabled: enabled,
          validator: validator,
          keyboardType: keyboardType,
          style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isSmallScreen ? 6 : 8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 12 : 16, 
              vertical: isSmallScreen ? 10 : 12
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(isSmallScreen ? 6 : 8),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            fillColor: enabled ? Colors.white : Colors.grey[100],
            filled: true,
            errorStyle: TextStyle(fontSize: isSmallScreen ? 11 : 12),
          ),
        ),
      ],
    );
  }
}