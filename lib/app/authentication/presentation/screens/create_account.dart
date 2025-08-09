import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:niklaar/utils/widgets/customtextfield.dart';
import 'package:niklaar/core/controller/authcontroller.dart';
import 'package:niklaar/app/authentication/presentation/screens/account_created_success.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentTab = 0;
  final AuthController _authController = Get.put(AuthController());

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _usernameController = TextEditingController();
  final _referralController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();


  final _basicInfoKey = GlobalKey<FormState>();
  final _usernameKey = GlobalKey<FormState>();
  final _passwordKey = GlobalKey<FormState>();

 
  bool _isBasicInfoValid = false;
  bool _isUsernameValid = false;
  bool _isPasswordValid = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
     
      if (_tabController.indexIsChanging) {
        if (!_canAccessTab(_tabController.index)) {
          _tabController.animateTo(_currentTab);
          return;
        }
      }
      setState(() {
        _currentTab = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    _referralController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateBasicInfo() {
    setState(() {
      _isBasicInfoValid = _firstNameController.text.isNotEmpty &&
          _lastNameController.text.isNotEmpty &&
          _emailController.text.isNotEmpty &&
          _phoneController.text.isNotEmpty &&
          _basicInfoKey.currentState?.validate() == true;
    });
  }

  void _validateUsername() {
    setState(() {
      _isUsernameValid = _usernameController.text.isNotEmpty &&
          _usernameKey.currentState?.validate() == true;
    });
  }

  void _validatePassword() {
    setState(() {
      _isPasswordValid = _passwordController.text.isNotEmpty &&
          _confirmPasswordController.text.isNotEmpty &&
          _passwordController.text == _confirmPasswordController.text &&
          _passwordController.text.length >= 8 &&
          _passwordKey.currentState?.validate() == true;
    });
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Enter a valid email';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Phone number is required';
    if (value.length < 11) return 'Enter a valid phone number/has to be 11 digits';
    return null;
  }

  String? _validatePasswordField(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Must be at least 8 characters';
    return null;
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Confirm password is required';
    if (value != _passwordController.text) return 'Passwords do not match';
    return null;
  }

  void _nextTab() {
    if (_currentTab < 2) {
      _tabController.animateTo(_currentTab + 1);
    } else {
      _createAccount();
    }
  }

  Future<void> _createAccount() async {
    if (!_isPasswordValid) return;

    print('Starting account creation...');
    print('First Name: ${_firstNameController.text.trim()}');
    print('Last Name: ${_lastNameController.text.trim()}');
    print('Email: ${_emailController.text.trim()}');
    print('Phone: ${_phoneController.text.trim()}');
    print('Username: ${_usernameController.text.trim()}');

    
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );

    final success = await _authController.completeRegistration(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      passwordConfirmation: _confirmPasswordController.text,
      username: _usernameController.text.trim(),
      referral: _referralController.text.trim().isEmpty 
          ? null 
          : _referralController.text.trim(),
    );

    
    Get.back();

    print('Registration result: $success');
    print('Error message: ${_authController.errorMessage.value}');

    if (success) {
      Get.snackbar(
        'Success',
        'Account created successfully!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green[100],
        colorText: Colors.green[800],
        duration: const Duration(seconds: 2),
      );
      
      
      Future.delayed(const Duration(seconds: 1), () {
        Get.off(() => const AccountCreatedSuccessScreen());
      });
    } else {
      Get.snackbar(
        'Registration Failed',
        _authController.errorMessage.value.isEmpty 
            ? 'Something went wrong. Please try again.' 
            : _authController.errorMessage.value,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red[100],
        colorText: Colors.red[800],
        duration: const Duration(seconds: 4),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        centerTitle: true,
        title: SvgPicture.asset(
          'assets/images/logo2.svg',
          height: 24,
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Sign In',
              style: GoogleFonts.montserrat(
                color: const Color(0xFF4A90E2),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Let's get you started",
                  style: GoogleFonts.montserrat(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Enter your details and create a password\nto set up your account",
                  style: GoogleFonts.montserrat(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[600],
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Stack(
              children: [
                
                Row(
                  children: [
                   
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: (_currentTab == 0 || _isBasicInfoValid) 
                              ? Colors.black87 
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        height: 44,
                      ),
                    ),
                    // Username tab background
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: (_currentTab == 1 || _isUsernameValid) 
                              ? Colors.black87 
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        height: 44,
                      ),
                    ),
                    // Password tab background
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: (_currentTab == 2 || _isPasswordValid) 
                              ? Colors.black87 
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        height: 44,
                      ),
                    ),
                  ],
                ),
                // TabBar with transparent indicator
                TabBar(
                  controller: _tabController,
                  indicator: const BoxDecoration(
                    color: Colors.transparent,
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerHeight: 0,
                  labelStyle: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  unselectedLabelStyle: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey[600],
                  tabs: [
                    Tab(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Basic Info',
                            style: TextStyle(
                              color: _canAccessTab(0) 
                                  ? ((_currentTab == 0 || _isBasicInfoValid) ? Colors.white : Colors.grey[600])
                                  : Colors.grey[400],
                            ),
                          ),
                          if (_isBasicInfoValid && _currentTab != 0) ...[
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.check, 
                              size: 16,
                              color: Color(0xFF4A90E2),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Username',
                            style: TextStyle(
                              color: _canAccessTab(1) 
                                  ? ((_currentTab == 1 || _isUsernameValid) ? Colors.white : Colors.grey[600])
                                  : Colors.grey[400],
                            ),
                          ),
                          if (_isUsernameValid && _currentTab != 1) ...[
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.check, 
                              size: 16,
                              color: Color(0xFF4A90E2),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Password',
                            style: TextStyle(
                              color: _canAccessTab(2) 
                                  ? ((_currentTab == 2 || _isPasswordValid) ? Colors.white : Colors.grey[600])
                                  : Colors.grey[400],
                            ),
                          ),
                          if (_isPasswordValid && _currentTab != 2) ...[
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.check, 
                              size: 16,
                              color: Color(0xFF4A90E2),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: const NeverScrollableScrollPhysics(), 
              children: [
                _buildBasicInfoTab(),
                _buildUsernameTab(),
                _buildPasswordTab(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              child: Obx(() => ElevatedButton(
                onPressed: _canProceed() && !_authController.isLoading.value 
                    ? _nextTab 
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _canProceed() && !_authController.isLoading.value
                      ? const Color(0xFF173A6B)
                      : const Color(0xFFCBD3E1),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _authController.isLoading.value
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        _currentTab == 2 ? 'Create account' : 'Continue',
                        style: GoogleFonts.montserrat(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
              )),
            ),
          ),
        ],
      ),
    );
  }

  bool _canProceed() {
    switch (_currentTab) {
      case 0:
        return _isBasicInfoValid;
      case 1:
        return _isUsernameValid;
      case 2:
        return _isPasswordValid;
      default:
        return false;
    }
  }

  bool _canAccessTab(int tabIndex) {
    switch (tabIndex) {
      case 0:
        return true; 
      case 1:
        return _isBasicInfoValid; 
      case 2:
        return _isBasicInfoValid && _isUsernameValid; 
      default:
        return false;
    }
  }

  Widget _buildBasicInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _basicInfoKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'First Name',
              controller: _firstNameController,
              onChanged: (_) => _validateBasicInfo(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Last Name',
              controller: _lastNameController,
              onChanged: (_) => _validateBasicInfo(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Email Address',
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: _validateEmail,
              onChanged: (_) => _validateBasicInfo(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Phone Number',
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              validator: _validatePhone,
              onChanged: (_) => _validateBasicInfo(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUsernameTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _usernameKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'Your Preferred Username',
              controller: _usernameController,
              hintText: '@username',
              onChanged: (_) => _validateUsername(),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Referral code',
              controller: _referralController,
              hintText: 'Optional',
              onChanged: (_) => _validateUsername(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPasswordTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _passwordKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: 'Create Password',
              controller: _passwordController,
              obscureText: _obscurePassword,
              validator: _validatePasswordField,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey[600],
                ),
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
              ),
              onChanged: (_) => _validatePassword(),
            ),
            const SizedBox(height: 8),
            Text(
              'Must be at least 8 characters.',
              style: GoogleFonts.montserrat(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Confirm Password',
              controller: _confirmPasswordController,
              obscureText: _obscureConfirmPassword,
              validator: _validateConfirmPassword,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureConfirmPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                  color: Colors.grey[600],
                ),
                onPressed: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
              ),
              onChanged: (_) => _validatePassword(),
            ),
          ],
        ),
      ),
    );
  }

}
