import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gunadarma_hackathon/screens/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'halaman_register.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // --- SEMUA LOGIKA DAN STATE ANDA TETAP SAMA ---
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';
  bool _showPassword = false;
  bool _loading = false;

  static const _demoName = 'Demo User';
  static const _demoEmail = 'demo@trashcash.app';
  static const _demoPassword = 'demo1234';
  static const _demoPhone = '081234567890';

  /// Signs in with a ready-made demo account (overwrites the locally stored
  /// account, since the app keeps a single account per device).
  Future<void> _useDemoAccount() async {
    setState(() => _loading = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_name', _demoName);
      await prefs.setString('user_phone', _demoPhone);
      await prefs.setString('user_email', _demoEmail);
      await prefs.setString('user_password', _demoPassword);
      await prefs.setInt('user_id', 1);
      await prefs.setBool('is_logged_in', true);
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
        (Route<dynamic> route) => false,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to open the demo account.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => _loading = true);

    try {
      final prefs = await SharedPreferences.getInstance();

      // Get stored credentials
      final storedEmail = prefs.getString('user_email');
      final storedPassword = prefs.getString('user_password');

      // Check if user exists and credentials match
      if (storedEmail == _email && storedPassword == _password) {
        // Login successful - save login state
        await prefs.setBool('is_logged_in', true);

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login successful!'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to home screen
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const HomeScreen()),
          (Route<dynamic> route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                'Invalid email or password. Please check your credentials.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to login. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }

    if (mounted) {
      setState(() => _loading = false);
    }
  }

  // --- PERUBAHAN UTAMA ADA DI DALAM BUILD METHOD INI ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          // Menambahkan gambar daun sebagai background
          // decoration: const BoxDecoration(
          //   image: DecorationImage(
          //     image: AssetImage("assets/images/background_leaves.png"), // <-- Ganti dengan path gambar background Anda
          //     fit: BoxFit.cover,
          //     opacity: 0.1,
          //   ),
          // ),
          child: Center(
            child: ConstrainedBox(
 constraints: const BoxConstraints(maxWidth: 440),
 child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 1. Logo dan Nama Aplikasi
                  // ## LOGO ANDA DIGANTI DI SINI ##
                  Image.asset(
                    'assets/images/Logosingle.png', // <-- Path ke logo single Anda
                    width: 200,
                    height: 200,
                  ),
                  const SizedBox(height: 0),
                  const Text(
                    'TrashCash',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E8B57), // SeaGreen
                    ),
                  ),
                  const SizedBox(height: 50),

                  // 2. Form Login
                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Email (bukan Phone Number)
                        const Text("Email :",
                            style:
                                TextStyle(fontSize: 16, color: Colors.black54)),
                        const SizedBox(height: 8),
                        TextFormField(
                          decoration:
                              _buildInputDecoration(hintText: 'Email :'),
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) =>
                              value!.isEmpty || !value.contains('@')
                                  ? 'Enter a valid email'
                                  : null,
                          onSaved: (value) => _email = value!,
                        ),
                        const SizedBox(height: 20),

                        // Password
                        const Text("Password:",
                            style:
                                TextStyle(fontSize: 16, color: Colors.black54)),
                        const SizedBox(height: 8),
                        TextFormField(
                          obscureText: !_showPassword,
                          decoration: _buildInputDecoration(
                            hintText: 'Password:',
                            suffixIcon: IconButton(
                              icon: Icon(
                                _showPassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              onPressed: () => setState(
                                  () => _showPassword = !_showPassword),
                            ),
                          ),
                          validator: (value) => value!.isEmpty
                              ? 'Password cannot be empty'
                              : null,
                          onSaved: (value) => _password = value!,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // 3. Tombol "Log in"
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _loading ? null : _handleSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFFFFD700), // Warna kuning
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: _loading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'Log in',
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Demo account
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _loading ? null : _useDemoAccount,
                      icon: const Icon(Icons.play_circle_outline,
                          color: Color(0xFF2E8B57)),
                      label: const Text(
                        'Use Demo Account',
                        style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF2E8B57),
                            fontWeight: FontWeight.bold),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: const BorderSide(color: Color(0xFF2E8B57)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 4. Link ke Halaman Sign Up
                  Center(
                    child: RichText(
                      text: TextSpan(
                        style: const TextStyle(
                            fontSize: 14, color: Colors.black54),
                        children: [
                          const TextSpan(text: "Don't have an account ? "),
                          TextSpan(
                            text: 'Sign up here',
                            style: const TextStyle(
                                color: Color(0xFF2E8B57),
                                fontWeight: FontWeight.bold),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) =>
                                          const RegisterPage()),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )),
          ),
        ),
      ),
    );
  }

  // Helper method untuk styling input field agar tidak berulang
  InputDecoration _buildInputDecoration(
      {required String hintText, Widget? suffixIcon}) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.grey),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide(color: Colors.grey.shade200, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Color(0xFF2E8B57), width: 1.5),
      ),
    );
  }
}
