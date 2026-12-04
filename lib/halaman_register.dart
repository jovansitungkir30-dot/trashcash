import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Asumsi halaman login ada di file ini atau diimpor dengan benar
// import 'halaman_login.dart';

class RegisterPage extends StatefulWidget {
  static const routeName = '/register';
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // --- SEMUA LOGIKA DAN STATE ANDA TETAP SAMA ---
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';
  String _name = '';
  // Tambahkan state untuk Phone Number
  String _phoneNumber = '';
  bool _agreedToTerms = false;
  bool _showPassword = false;
  bool _loading = false;
  // State dan fungsi lama (role, location, dll.) bisa Anda hapus jika tidak diperlukan lagi
  // String _role = 'seller';
  // Map<String, double>? _location;
  // String _description = '';

  Future<void> _handleSubmit() async {
    // Validasi tambahan untuk checkbox
    if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You must agree to the terms and conditions.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() => _loading = true);

    try {
      final prefs = await SharedPreferences.getInstance();

      // Check if email already exists
      final existingEmail = prefs.getString('user_email');
      if (existingEmail == _email) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content:
                Text('Email already registered. Please use a different email.'),
            backgroundColor: Colors.red,
          ),
        );
        setState(() => _loading = false);
        return;
      }

      // Save user data locally
      await prefs.setString('user_name', _name);
      await prefs.setString('user_phone', _phoneNumber);
      await prefs.setString('user_email', _email);
      await prefs.setString('user_password', _password);
      await prefs.setInt('user_id',
          DateTime.now().millisecondsSinceEpoch); // Generate unique ID

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registration successful! Please log in.'),
          backgroundColor: Colors.green,
        ),
      );

      // Navigate back to login page
      Navigator.of(context).pop();
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to save user data. Please try again.'),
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
          //     image: AssetImage(
          //         "assets/images/background_leaves.png"), // <-- Ganti dengan path gambar background Anda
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Logo dan Nama Aplikasi
                Row(
                  children: [
                    // ## GANTI LOGO ANDA DI SINI ##
                    Image.asset(
                      'assets/images/Logosingle.png', // <-- Ganti dengan path logo Anda
                      width: 40,
                      height: 40,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'TrashCash',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2E8B57), // SeaGreen
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // 2. Form Pendaftaran
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Full Name
                      const Text("Full name :",
                          style:
                              TextStyle(fontSize: 16, color: Colors.black54)),
                      const SizedBox(height: 8),
                      TextFormField(
                        decoration: _buildInputDecoration(hintText: 'name :'),
                        validator: (value) =>
                            value!.isEmpty ? 'Full name cannot be empty' : null,
                        onSaved: (value) => _name = value!,
                      ),
                      const SizedBox(height: 20),

                      // Phone Number
                      const Text("Phone number :",
                          style:
                              TextStyle(fontSize: 16, color: Colors.black54)),
                      const SizedBox(height: 8),
                      TextFormField(
                        decoration:
                            _buildInputDecoration(hintText: 'Phone number :'),
                        keyboardType: TextInputType.phone,
                        validator: (value) => value!.isEmpty
                            ? 'Phone number cannot be empty'
                            : null,
                        onSaved: (value) => _phoneNumber = value!,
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
                            onPressed: () =>
                                setState(() => _showPassword = !_showPassword),
                          ),
                        ),
                        validator: (value) => value!.length < 6
                            ? 'Password must be at least 6 characters'
                            : null,
                        onSaved: (value) => _password = value!,
                      ),
                      const SizedBox(height: 20),

                      // Email
                      const Text("Email :",
                          style:
                              TextStyle(fontSize: 16, color: Colors.black54)),
                      const SizedBox(height: 8),
                      TextFormField(
                        decoration: _buildInputDecoration(hintText: 'Email :'),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) =>
                            value!.isEmpty || !value.contains('@')
                                ? 'Enter a valid email'
                                : null,
                        onSaved: (value) => _email = value!,
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),

                // 3. Terms and Conditions
                Row(
                  children: [
                    Checkbox(
                      value: _agreedToTerms,
                      onChanged: (value) {
                        setState(() {
                          _agreedToTerms = value!;
                        });
                      },
                      activeColor: const Color(0xFF2E8B57),
                    ),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          style: const TextStyle(
                              fontSize: 14, color: Colors.black54),
                          children: [
                            const TextSpan(text: 'I agree to '),
                            TextSpan(
                              text: 'the terms and conditions',
                              style: const TextStyle(
                                  color: Color(0xFF2E8B57),
                                  decoration: TextDecoration.underline),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  // Aksi saat teks 'the terms and conditions' diklik
                                  print('Terms and conditions clicked!');
                                },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // 4. Tombol "Create an account"
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _loading ? null : _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700), // Warna kuning
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: _loading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Create an account',
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                  ),
                ),
                const SizedBox(height: 20),

                // 5. Link ke Halaman Login
                Center(
                  child: RichText(
                    text: TextSpan(
                      style:
                          const TextStyle(fontSize: 14, color: Colors.black54),
                      children: [
                        const TextSpan(text: 'You have an account ? '),
                        TextSpan(
                          text: 'Log in',
                          style: const TextStyle(
                              color: Color(0xFF2E8B57),
                              fontWeight: FontWeight.bold),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Kembali ke halaman login
                              Navigator.of(context).pop();
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ))),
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
