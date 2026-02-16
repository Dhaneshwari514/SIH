import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isSignup = false;
  bool showPassword = false;
  String selectedRole = 'Student';
  String selectedLanguage = 'English';
  
  // Additional form controllers for profile data
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _schoolController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _classController = TextEditingController();
  String _selectedGender = 'Male';
  bool _termsAccepted = false;
  
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _schoolController.dispose();
    _ageController.dispose();
    _classController.dispose();
    super.dispose();
  }

  Future<void> _showPopup(String title, String message, {bool success = false}) async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Icon(
              success ? Icons.check_circle_outline : Icons.error_outline,
              color: success ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(title, style: TextStyle(color: success ? Colors.green : Colors.red, fontWeight: FontWeight.bold))),
          ],
        ),
        content: Text(
          message,
          style: TextStyle(color: Colors.black87, fontSize: 16),
        ),
        actions: [
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: success ? Colors.green : Colors.red,
              textStyle: const TextStyle(fontWeight: FontWeight.bold),
            ),
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _signup() async {
    final url = Uri.parse('https://auth-pi-coral.vercel.app/api/auth/signup');
    final body = {
      "fullName": _nameController.text,
      "emailOrUsername": _emailController.text,
      "password": _passwordController.text,
      "school": _schoolController.text,
      "age": int.tryParse(_ageController.text) ?? 0,
      "class": _classController.text,
      "gender": _selectedGender.toLowerCase(),
      "role": selectedRole.toLowerCase(),
      "language": selectedLanguage.substring(0,2).toLowerCase(),
      "termsAccepted": _termsAccepted,
    };
    
    // Debug: Print the request data
    print('Signup Request Data: $body');
    
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
      
      // Debug: Print the response details
      print('Signup Response Status Code: ${response.statusCode}');
      print('Signup Response Body: ${response.body}');
      
      final resp = jsonDecode(response.body);
      final msg = resp['message']?.toString().toLowerCase() ?? '';
      String errorDetails = '';
      if (resp['errors'] != null) {
        if (resp['errors'] is List) {
          errorDetails = (resp['errors'] as List).map((e) => e.toString()).join('\n');
        } else if (resp['errors'] is Map) {
          errorDetails = (resp['errors'] as Map).values.map((e) => e.toString()).join('\n');
        }
      }
      if (response.statusCode == 200 || msg.contains('success')) {
        await _showPopup('Success', resp['message'] ?? 'Signup successful!', success: true);
        if (selectedRole == 'Student') {
          Navigator.pushReplacementNamed(context, '/dashboard');
        } else if (selectedRole == 'Teacher') {
          Navigator.pushReplacementNamed(context, '/teacher');
        } else if (selectedRole == 'Parent') {
          Navigator.pushReplacementNamed(context, '/parent');
        }
      } else if (response.statusCode == 409 || msg.contains('already')) {
        String errorMsg = resp['message'] ?? 'User already registered.';
        if (errorMsg.toLowerCase().contains('email')) {
          errorMsg = 'This email is already registered. Please use another email or login.';
        }
        await _showPopup('Already Registered', errorMsg + (errorDetails.isNotEmpty ? '\n$errorDetails' : ''), success: false);
      } else if (resp['message'] != null && resp['message'].toString().isNotEmpty) {
        await _showPopup('Signup Failed', resp['message'] + (errorDetails.isNotEmpty ? '\n$errorDetails' : ''), success: false);
      } else if (errorDetails.isNotEmpty) {
        await _showPopup('Signup Failed', errorDetails, success: false);
      } else {
        await _showPopup('Signup Failed', 'Signup failed. Please try again.', success: false);
      }
    } catch (e) {
      await _showPopup('Error', 'Error: $e', success: false);
    }
  }

  Future<void> _login() async {
    final url = Uri.parse('https://auth-pi-coral.vercel.app/api/auth/login');
    final body = {
      "emailOrUsername": _emailController.text,
      "password": _passwordController.text,
      "role": selectedRole.toLowerCase(),
      "language": selectedLanguage.substring(0,2).toLowerCase(),
    };
    
    // Debug: Print the request data
    print('Login Request Data: $body');
    
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );
      
      // Debug: Print the response details
      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
      
      final resp = jsonDecode(response.body);
      String errorMsg = resp['message'] ?? '';
      if (response.statusCode == 200) {
        await _showPopup('Success', resp['message'] ?? 'Login successful!', success: true);
        if (selectedRole == 'Student') {
          Navigator.pushReplacementNamed(context, '/dashboard');
        } else if (selectedRole == 'Teacher') {
          Navigator.pushReplacementNamed(context, '/teacher');
        } else if (selectedRole == 'Parent') {
          Navigator.pushReplacementNamed(context, '/parent');
        }
      } else if (response.statusCode == 401 || (errorMsg.toLowerCase().contains('invalid'))) {
        if (errorMsg.toLowerCase().contains('invalid')) {
          errorMsg = 'Email or password do not match. Please enter the correct email and password.';
        } else if (errorMsg.toLowerCase().contains('email')) {
          errorMsg = 'This email is not registered. Please signup first.';
        } else if (errorMsg.toLowerCase().contains('password')) {
          errorMsg = 'Incorrect password. Please try again.';
        }
        await _showPopup('Login Error', errorMsg, success: false);
      } else if (resp['message'] != null && resp['message'].toString().isNotEmpty) {
        await _showPopup('Login Failed', resp['message'], success: false);
      } else {
        await _showPopup('Login Failed', 'Login failed. Please try again.', success: false);
      }
    } catch (e) {
      await _showPopup('Error', 'Error: $e', success: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final bool isMobile = width < 700;
    final Color primary = const Color(0xFF649FFF);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isMobile ? 16 : 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 24, offset: Offset(0, 12))],
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 32, vertical: isMobile ? 20 : 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Logo + Title
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF649FFF), Color(0xFF92C1F0)],
                            ),
                          ),
                          child: const Icon(Icons.school_rounded, color: Colors.white),
                        ),
                        const SizedBox(width: 10),
                        RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: 'Learn',
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF649FFF),
                                ),
                              ),
                              TextSpan(
                                text: 'Xplore',
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF9C27B0),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text('Welcome to LearnXploreeeee', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),

                    const SizedBox(height: 16),
                    
                    // Language Selection
                    Center(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF2F5FF),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE0E7FF), width: 1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.language, color: Color(0xFF649FFF), size: 20),
                            const SizedBox(width: 8),
                            Text('Language:', style: TextStyle(fontWeight: FontWeight.w500, fontSize: isMobile ? 14 : 16)),
                            const SizedBox(width: 8),
                            DropdownButton<String>(
                              value: selectedLanguage,
                              icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF649FFF)),
                              elevation: 2,
                              isDense: isMobile,
                              underline: Container(height: 0),
                              style: TextStyle(color: const Color(0xFF333333), fontWeight: FontWeight.w500, fontSize: isMobile ? 14 : 16),
                              onChanged: (String? newValue) {
                                if (newValue != null) {
                                  setState(() {
                                    selectedLanguage = newValue;
                                  });
                                }
                              },
                              items: <String>[
                                'English',
                                'Gujarati',
                                'Hindi',
                                'Marathi',
                                'Odia',
                                'Punjabi',
                                'Sindhi',
                                'Tamil',
                                'Telugu',
                                'Urdu',
                              ].map<DropdownMenuItem<String>>((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Toggle Login / Signup
                    Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F3FF),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        children: [
                          _ToggleChip(
                            label: 'Login',
                            active: !isSignup,
                            onTap: () => setState(() => isSignup = false),
                          ),
                          _ToggleChip(
                            label: 'Signup',
                            active: isSignup,
                            onTap: () => setState(() => isSignup = true),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Form fields
                    if (isSignup)
                      _TextField(
                        label: 'Full Name',
                        icon: Icons.person_outline,
                        controller: _nameController,
                      ),
                    _TextField(
                      label: 'Email / Username',
                      icon: Icons.alternate_email,
                      keyboardType: TextInputType.emailAddress,
                      controller: _emailController,
                    ),
                    _TextField(
                      label: 'Password',
                      icon: Icons.lock_outline,
                      obscure: !showPassword,
                      controller: _passwordController,
                      trailing: IconButton(
                        icon: Icon(showPassword ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => showPassword = !showPassword),
                      ),
                    ),
                    
                    if (isSignup) ...[  
                      const SizedBox(height: 10),
                      _TextField(
                        label: 'School',
                        icon: Icons.school,
                        controller: _schoolController,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _TextField(
                              label: 'Age',
                              icon: Icons.cake,
                              controller: _ageController,
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _TextField(
                              label: 'Class',
                              icon: Icons.class_,
                              controller: _classController,
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          children: [
                            const Text('Gender: ', style: TextStyle(fontWeight: FontWeight.w500)),
                            const SizedBox(width: 10),
                            DropdownButton<String>(
                              value: _selectedGender,
                              items: ['Male', 'Female', 'Other']
                                  .map((gender) => DropdownMenuItem(
                                        value: gender,
                                        child: Text(gender),
                                      ))
                                  .toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() {
                                    _selectedGender = value;
                                  });
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 10),
                    if (!isSignup)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(onPressed: () {}, child: const Text('Forgot Password?')),
                      ),

                    if (isSignup)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4.0),
                        child: Row(
                          children: [
                            Checkbox(
                              value: _termsAccepted,
                              onChanged: (v) {
                                setState(() {
                                  _termsAccepted = v ?? false;
                                });
                              },
                            ),
                            const Text('I agree to the Terms & Conditions'),
                          ],
                        ),
                      ),

                    const SizedBox(height: 6),

                    // Role selection
                    Text('Select role', style: TextStyle(fontWeight: FontWeight.w700, color: Colors.grey[800])),
                    const SizedBox(height: 10),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final bool row = constraints.maxWidth >= 700;
                        final children = [
                          _RoleCard(title: 'Student', icon: Icons.emoji_people_rounded, selected: selectedRole == 'Student', onTap: () => setState(() => selectedRole = 'Student')),
                          _RoleCard(title: 'Teacher', icon: Icons.edit_note_rounded, selected: selectedRole == 'Teacher', onTap: () => setState(() => selectedRole = 'Teacher')),
                          _RoleCard(title: 'Parent', icon: Icons.family_restroom_rounded, selected: selectedRole == 'Parent', onTap: () => setState(() => selectedRole = 'Parent')),
                        ];
                        return row
                            ? Row(children: [for (int i = 0; i < children.length; i++) ...[Expanded(child: children[i]), if (i < children.length - 1) const SizedBox(width: 12)]])
                            : Column(children: [for (int i = 0; i < children.length; i++) ...[children[i], if (i < children.length - 1) const SizedBox(height: 12)]]);
                      },
                    ),

                    const SizedBox(height: 18),

                    // CTA
                    SizedBox(
                      height: 48,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: const LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [Color(0xFF649FFF), Color(0xFF92C1F0), Color(0xFF649FFF)],
                            stops: [0, .5, 1],
                          ),
                          boxShadow: const [BoxShadow(color: Color(0x26649FFF), blurRadius: 12, offset: Offset(0, 6))],
                        ),
                        child: TextButton(
                          onPressed: () async {
                            if (isSignup) {
                              if (_nameController.text.isEmpty ||
                                  _emailController.text.isEmpty ||
                                  _passwordController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please fill in all required fields')),
                                );
                                return;
                              }
                              await _signup();
                            } else {
                              if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Please enter email and password')),
                                );
                                return;
                              }
                              await _login();
                            }
                          },
                          style: TextButton.styleFrom(foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: Text(isSignup ? 'Create Account' : 'Login', style: const TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ToggleChip extends StatelessWidget {
  final String label; final bool active; final VoidCallback onTap;
  const _ToggleChip({required this.label, required this.active, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: active ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(label, style: TextStyle(fontWeight: FontWeight.w700, color: active ? const Color(0xFF3B64E6) : Colors.black87)),
          ),
        ),
      ),
    );
  }
}

class _TextField extends StatelessWidget {
  final String label; final IconData icon; final bool obscure; final TextInputType? keyboardType; final Widget? trailing;
  final TextEditingController? controller;
  const _TextField({required this.label, required this.icon, this.obscure = false, this.keyboardType, this.trailing, this.controller});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: trailing,
          filled: true,
          fillColor: const Color(0xFFF2F5FF),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title; final IconData icon; final bool selected; final VoidCallback onTap;
  const _RoleCard({required this.title, required this.icon, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF649FFF), Color(0xFF8AC6FF)],
          ),
          boxShadow: const [BoxShadow(color: Color(0x14649FFF), blurRadius: 16, offset: Offset(0, 8))],
          border: Border.all(color: selected ? const Color(0xFF3B64E6) : Colors.transparent, width: selected ? 2 : 0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
          ],
        ),
      ),
    );
  }
}


