import 'package:flutter/material.dart';
import 'package:matrimony/user_list.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animated Login',
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // Theme Colors - Consistent with UserList, AddEdit, ViewMore, About
  static const Color primaryColor = Color(0xFFe9311e);
  static const Color secondaryColor = Color(0xFF32231c);
  static const Color accentColor = Color(0xFFea154f);
  static const Color darkAccentColor = Color(0xFF8c1f36);
  static const Color textColor = Colors.white;
  static const Color fadedTextColor = Colors.white70;
  static const Color goldenColor = Color(0xFFFFD700);
  static const Color darkTextColor = Color(0xFF32231c);


  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1), // Starts below the screen.
      end: Offset.zero,   // Ends at its natural position (Offset(0, 0) can be replaced by Offset.zero).
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: secondaryColor, // Dark Background Color
      body: Center(
        child: SingleChildScrollView(
          child: SizedBox(
            width: screenWidth * 0.9, // Card takes 90% of screen width
            child: SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Card(
                  elevation: 8, // Reduced elevation for softer shadow
                  color: secondaryColor, // Card background matches the scaffold
                  shadowColor: darkAccentColor.withOpacity(0.4), // Darker shadow
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18), // Slightly less rounded corners
                    side: BorderSide(color: accentColor.withOpacity(0.2), width: 1), // Subtle accent border
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          // Login Heading
                          Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 36, // Slightly larger and bolder
                              fontWeight: FontWeight.bold,
                              color: textColor, // White Text Color
                            ),
                          ),
                          const SizedBox(height: 40),
                          // Email Field
                          TextFormField(
                            style: TextStyle(fontSize: 18, color: textColor), // White input text
                            decoration: InputDecoration(
                              labelText: 'Email',
                              labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold), // Faded label
                              hintText: 'Enter your email',
                              hintStyle: TextStyle(color: fadedTextColor.withOpacity(0.8)), // Faded hint
                              prefixIcon: Icon(Icons.email_outlined, color: accentColor), // Outlined Email Icon, accent color
                              filled: true,
                              fillColor: darkAccentColor.withOpacity(0.1), // Very subtle dark fill
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 20, horizontal: 16),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: accentColor.withOpacity(0.3)), // Subtle accent border
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: accentColor, width: 2), // Accent color focused border
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: accentColor.withOpacity(0.1)), // Even subtler border when not focused
                              ),
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                                return 'Please enter a valid email';
                              }
                              return null;
                            },
                            onSaved: (value) => email = value!,
                          ),
                          const SizedBox(height: 28),
                          // Password Field
                          TextFormField(
                            style: TextStyle(fontSize: 18, color: textColor),
                            // White input text
                            decoration: InputDecoration(
                              labelText: 'Password',
                              labelStyle: TextStyle(color: fadedTextColor, fontWeight: FontWeight.bold), // Faded label
                              hintText: 'Enter your password',
                              hintStyle: TextStyle(color: fadedTextColor.withOpacity(0.8)), // Faded hint
                              prefixIcon: Icon(Icons.lock_outline, color: accentColor), // Outlined Lock Icon, accent color
                              filled: true,
                              fillColor: darkAccentColor.withOpacity(0.1), // Very subtle dark fill
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 20, horizontal: 16),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: accentColor, width: 2), // Accent color focused border
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(color: accentColor.withOpacity(0.1)), // Even subtler border when not focused
                              ),
                            ),
                            obscureText: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your password';
                              }
                              if (value.length < 6) {
                                return 'Password must be at least 6 characters';
                              }
                              return null;
                            },
                            onSaved: (value) => password = value!,
                          ),
                          const SizedBox(height: 40),
                          // Submit Button
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentColor, // Accent Button Color
                              padding: const EdgeInsets.symmetric(
                                  vertical: 20, horizontal: 40),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                Navigator.of(context).pushReplacement( // Replaced push with pushReplacement to prevent back navigation to login
                                  MaterialPageRoute(
                                    builder: (context) => UserList(),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              'Submit',
                              style: TextStyle(fontSize: 20, color: darkTextColor, fontWeight: FontWeight.bold), // Dark button text, bolder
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
      ),
    );
  }
}