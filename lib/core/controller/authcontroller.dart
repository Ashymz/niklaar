import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/constants.dart';
import '../models/auth_response.dart';
import '../models/user_model.dart';

class AuthController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final Rxn<User> currentUser = Rxn<User>();
  final RxString accessToken = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadStoredToken();
  }

  Future<void> loadStoredToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    if (token != null) {
      accessToken.value = token;
    }
  }

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', token);
    accessToken.value = token;
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    accessToken.value = '';
    currentUser.value = null;
  }

  Future<bool> registerStepOne({
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String email,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('=== STEP ONE REGISTRATION ===');
      print('URL: $baseUrl/auth/register/step-one');
      print('Fields: {first_name: $firstName, last_name: $lastName, phone_number: $phoneNumber, email: $email}');

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/auth/register/step-one'),
      );

      request.fields.addAll({
        'first_name': firstName,
        'last_name': lastName,
        'phone_number': phoneNumber,
        'email': email,
      });

      print('Sending request...');
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print('Parsed JSON: $jsonResponse');
        
        final authResponse = AuthResponse.fromJson(jsonResponse);
        
        currentUser.value = authResponse.data.user;
        
        if (authResponse.data.accessToken != null) {
          await saveToken(authResponse.data.accessToken!);
          print('Token saved: ${authResponse.data.accessToken}');
        }
        
        print('Step One SUCCESS');
        return true;
      } else {
        try {
          final jsonResponse = json.decode(response.body);
          print('Error Response: $jsonResponse');
          
          
          String errorMsg = 'Registration failed';
          
          if (jsonResponse['data'] != null) {
            final data = jsonResponse['data'];
            
            
            if (data['message'] != null) {
              errorMsg = data['message'];
            }
            
            
            if (data['error'] != null) {
              final errors = data['error'] as Map<String, dynamic>;
              List<String> errorDetails = [];
              
              errors.forEach((field, messages) {
                if (messages is List && messages.isNotEmpty) {
                  errorDetails.addAll(messages.cast<String>());
                }
              });
              
              if (errorDetails.isNotEmpty) {
                errorMsg = errorDetails.join('\n');
              }
            }
          }
          
          errorMessage.value = errorMsg;
          print('Parsed Error: $errorMsg');
        } catch (e) {
          errorMessage.value = 'Server error: ${response.statusCode}';
          print('JSON parse error: $e');
        }
        return false;
      }
    } catch (e) {
      print('Network Exception: $e');
      errorMessage.value = 'Network error: ${e.toString()}';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> updateProfile({
    required String password,
    required String passwordConfirmation,
    required String username,
    String? referral,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('=== STEP TWO PROFILE UPDATE ===');
      print('URL: $baseUrl/auth/register/profile_level_1');
      print('Authorization: Bearer ${accessToken.value}');
      print('Fields: {username: $username, referral: $referral}');

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/auth/register/profile_level_1'),
      );

      request.headers.addAll({
        'Authorization': 'Bearer ${accessToken.value}',
      });

      request.fields.addAll({
        'password': password,
        'password_confirmation': passwordConfirmation,
        'username': username,
        'referral': referral ?? '',
      });

      print('Sending profile update request...');
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      print('Profile Response Status Code: ${response.statusCode}');
      print('Profile Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        print('Profile Parsed JSON: $jsonResponse');
        
        final profileResponse = ProfileUpdateResponse.fromJson(jsonResponse);
        
        currentUser.value = profileResponse.data.user;
        
        print('Step Two SUCCESS');
        return true;
      } else {
        try {
          final jsonResponse = json.decode(response.body);
          print('Profile Error Response: $jsonResponse');
          
          
          String errorMsg = 'Profile update failed';
          
          if (jsonResponse['data'] != null) {
            final data = jsonResponse['data'];
            
            
            if (data['message'] != null) {
              errorMsg = data['message'];
            }
            
           
            if (data['error'] != null) {
              final errors = data['error'] as Map<String, dynamic>;
              List<String> errorDetails = [];
              
              errors.forEach((field, messages) {
                if (messages is List && messages.isNotEmpty) {
                  errorDetails.addAll(messages.cast<String>());
                }
              });
              
              if (errorDetails.isNotEmpty) {
                errorMsg = errorDetails.join('\n');
              }
            }
          }
          
          errorMessage.value = errorMsg;
          print('Profile Parsed Error: $errorMsg');
        } catch (e) {
          errorMessage.value = 'Profile server error: ${response.statusCode}';
          print('Profile JSON parse error: $e');
        }
        return false;
      }
    } catch (e) {
      print('Profile Network Exception: $e');
      errorMessage.value = 'Network error: ${e.toString()}';
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> completeRegistration({
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String username,
    String? referral,
  }) async {
   
    final stepOneSuccess = await registerStepOne(
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      email: email,
    );

    if (!stepOneSuccess) {
      return false;
    }

    
    final stepTwoSuccess = await updateProfile(
      password: password,
      passwordConfirmation: passwordConfirmation,
      username: username,
      referral: referral,
    );

    return stepTwoSuccess;
  }
}
