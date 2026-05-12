import 'package:adventurer_guild/widgets/input_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil data
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    _levelController.dispose();
    _rankController.dispose();
    _jobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F), // Very dark background
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const NetworkImage(
              'https://images.unsplash.com/photo-1534293164326-0e4b857736f8?auto=format&fit=crop&q=80&w=1000', // Cyberpunk city background
            ),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.7),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1A1A).withOpacity(0.85),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: colorScheme.primary.withOpacity(0.6),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.6),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.memory,
                        size: 64,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        "System Login",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.orbitron(
                          textStyle: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "Authenticate to access the Cyber Mercenary Network.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Input Name
                      Inputfieldwidget(
                        controller: _nameController,
                        label: "User ID",
                        hintText: "Enter your handle",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Name cannot be empty.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Password
                      Inputfieldwidget(
                        controller: _passwordController,
                        label: "Access Code",
                        hintText: "Enter a secure passkey",
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password must consist of at least 8 characters.";
                          }
                          if (value.length < 8) {
                            return "Password must be at least 8 characters.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Level
                      Inputfieldwidget(
                        controller: _levelController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        label: "Clearance Level",
                        hintText: "e.g. 15",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "only numbers can be filled in.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Rank
                      Inputfieldwidget(
                        controller: _rankController,
                        maxLength: 1,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp('[a-zA-Z]'),
                          ),
                        ],
                        label: "Operative Rank",
                        hintText: "A, B, C, D, E, F, S",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Only letters may be filled in.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Job
                      Inputfieldwidget(
                        controller: _jobController,
                        label: "Specialization",
                        hintText: "e.g. Netrunner, Solo, Techie",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Job Class cannot be empty.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 40),

                      // Submit Button
                      SizedBox(
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.pushReplacementNamed(
                                context,
                                "/",
                                arguments: {
                                  'name': _nameController.text,
                                  'level': int.tryParse(_levelController.text) ?? 1,
                                  'role': _jobController.text,
                                  'rank': _rankController.text.toUpperCase(),
                                },
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colorScheme.primary,
                            foregroundColor: const Color(0xFF1A1A1A),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 5,
                            shadowColor: colorScheme.primary,
                          ),
                          child: Text(
                            "INITIALIZE CONNECTION",
                            style: GoogleFonts.orbitron(
                              textStyle: const TextStyle(
                                letterSpacing: 2,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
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
    );
  }
}
