import 'package:flutter/material.dart';
import 'package:press_club/Colors/AppTheme.dart';
import 'package:press_club/Models/models.dart';
import 'package:press_club/Screens/DashBoard.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

class AuthScreen extends StatefulWidget {
  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;
  UserRole selectedRole = UserRole.journalist;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _organizationController = TextEditingController();
  bool _isLoading = false;
  final _supabase = supabase.Supabase.instance.client;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _organizationController.dispose();
    super.dispose();
  }

  Future<void> _handleAuth() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      if (isLogin) {
        // Handle Login
        final response = await _supabase.auth.signInWithPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );

        if (response.user != null) {
          // Fetch user profile from the profiles table
          final profileData = await _supabase
              .from('profiles')
              .select()
              .eq('id', response.user!.id)
              .single();

          final user = User.fromJson(profileData);

          // Check if user is approved
          if (!user.isApproved) {
            // Sign out the user and show pending approval message
            await _supabase.auth.signOut();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Your account is pending approval. Please contact the administrator.',
                ),
                duration: Duration(seconds: 5),
                backgroundColor: Colors.orange,
              ),
            );
            return;
          }

          // Navigate to dashboard if approved
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => MainDashboard(user: user),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Login failed')),
          );
        }
      } else {
        // Handle Signup
        final authResponse = await _supabase.auth.signUp(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          data: {
            'name': _nameController.text.trim(),
            'role': selectedRole.toString().split('.').last,
            'organization': selectedRole == UserRole.brand
                ? _organizationController.text.trim()
                : null,
          },
        );

        if (authResponse.user != null) {
          // Create user object
          final user = User(
            id: authResponse.user!.id,
            name: _nameController.text.trim(),
            email: _emailController.text.trim(),
            role: selectedRole,
            isApproved: selectedRole != UserRole.brand, // Brands need approval
            organization: selectedRole == UserRole.brand
                ? _organizationController.text.trim()
                : null,
          );

          // The profile will be automatically created by the database trigger
          // But let's also manually insert to ensure consistency
          try {
            await _supabase.from('profiles').insert(user.toJson());
          } catch (insertError) {
            // Profile might already exist due to trigger, that's okay
            print('Profile insert error (might be expected): $insertError');
          }

          if (selectedRole == UserRole.brand) {
            // Sign out the user and show approval pending message
            await _supabase.auth.signOut();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Registration successful! Your brand account is pending approval. You will be notified once approved.',
                ),
                duration: Duration(seconds: 5),
                backgroundColor: Colors.orange,
              ),
            );
            // Switch back to login mode
            setState(() {
              isLogin = true;
            });
          } else {
            // Auto-approved users can proceed
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Registration successful')),
            );

            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => MainDashboard(user: user),
              ),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Signup failed')),
          );
        }
      }
    } on supabase.AuthException catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: ${error.message}')),
      );
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unexpected error occurred: $error')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _continueAsGuest() async {
    final guestUser = User(
      id: 'guest_${DateTime.now().millisecondsSinceEpoch}',
      name: 'Guest',
      email: 'guest@example.com',
      role: UserRole.guest,
      isApproved: true,
    );

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => MainDashboard(user: guestUser),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppTheme.primaryColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppTheme.primaryColor, width: 2),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter $label';
        }
        if (label == 'Email' &&
            !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
          return 'Please enter a valid email';
        }
        if (label == 'Password' && value.length < 6) {
          return 'Password must be at least 6 characters';
        }
        if (label == 'Full Name' && value.trim().length < 2) {
          return 'Please enter a valid full name';
        }
        if (label == 'Organization' &&
            selectedRole == UserRole.brand &&
            value.trim().isEmpty) {
          return 'Organization is required for brands';
        }
        return null;
      },
    );
  }

  Widget _buildRoleSelector() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: DropdownButtonFormField<UserRole>(
        value: selectedRole,
        decoration: InputDecoration(
          labelText: 'Role',
          prefixIcon: Icon(Icons.work, color: AppTheme.primaryColor),
          border: InputBorder.none,
        ),
        items: [
          DropdownMenuItem(
            value: UserRole.journalist,
            child: Text('Journalist'),
          ),
          DropdownMenuItem(
            value: UserRole.brand,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Brand'),
                Text(
                  '(Requires approval)',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
        onChanged: (role) {
          setState(() {
            selectedRole = role!;
          });
        },
        validator: (value) {
          if (value == null) {
            return 'Please select a role';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryColor,
              AppTheme.secondaryColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Card(
                elevation: 16,
                shadowColor: Colors.black26,
                child: Container(
                  padding: EdgeInsets.all(32),
                  constraints: BoxConstraints(maxWidth: 400),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.article,
                          size: 64,
                          color: AppTheme.primaryColor,
                        ),
                        SizedBox(height: 24),
                        Text(
                          isLogin ? 'Welcome Back' : 'Join Press Club',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        SizedBox(height: 32),
                        if (!isLogin) ...[
                          _buildTextField(
                            controller: _nameController,
                            label: 'Full Name',
                            icon: Icons.person,
                          ),
                          SizedBox(height: 16),
                          _buildRoleSelector(),
                          SizedBox(height: 16),
                          if (selectedRole == UserRole.brand) ...[
                            _buildTextField(
                              controller: _organizationController,
                              label: 'Organization',
                              icon: Icons.business,
                            ),
                            SizedBox(height: 16),
                          ],
                        ],
                        _buildTextField(
                          controller: _emailController,
                          label: 'Email',
                          icon: Icons.email,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        SizedBox(height: 16),
                        _buildTextField(
                          controller: _passwordController,
                          label: 'Password',
                          icon: Icons.lock,
                          obscureText: true,
                        ),
                        SizedBox(height: 32),
                        _isLoading
                            ? CircularProgressIndicator()
                            : SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: _handleAuth,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primaryColor,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    isLogin ? 'Login' : 'Sign Up',
                                    style: TextStyle(fontSize: 16),
                                  ),
                                ),
                              ),
                        SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isLogin
                                  ? "Don't have an account? "
                                  : "Already have an account? ",
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  isLogin = !isLogin;
                                });
                              },
                              child: Text(
                                isLogin ? 'Sign Up' : 'Login',
                                style: TextStyle(
                                  color: AppTheme.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        TextButton(
                          onPressed: _continueAsGuest,
                          child: Text(
                            'Continue as Guest',
                            style: TextStyle(
                              color: AppTheme.accentColor,
                              fontWeight: FontWeight.w600,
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
        ),
      ),
    );
  }
}
