import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// --- GLOBAL LANGUAGE MANAGER ---
class LanguageProvider extends ChangeNotifier {
  static String selectedLang = 'English';

  static final Map<String, Map<String, String>> localized = {
    'English': {
      'phone': 'Phone No',
      'otp': '6-Digit OTP',
      'login_btn': 'Sign In',
      'signup_btn': 'Create Account',
      'get_otp': 'Send OTP',
      'email': 'Email Address',
      'pass': 'Password',
      'to_signup': "New here? Register now",
      'to_login': 'Have an account? Login',
      'use_otp': 'Use OTP Login',
      'use_email': 'Use Email/Pass',
      'complaints': 'Complaints',
      'staff_list': 'Staff List',
      'logout': 'Logout',
      'report': 'Report Issue',
      'work_done': 'Describe work done...',
      'submit': 'Submit Work',
      'status': 'Status',
      'issue': 'Issue',
      'satisfied': 'Satisfied',
      'unsatisfied': 'Unsatisfied',
      'feedback': 'Work Feedback',
      'verify': 'Verify',
      'reopen': 'Re-Open',
      'reason': 'Reason for dissatisfaction',
      'select_floor': 'Select Floor',
      'ground': 'Ground Floor',
      'floor': 'Floor',
      'resolved': 'Resolved',
      'unresolved': 'Unresolved',
      'assign': 'Assign Staff',
      'reject': 'Rejected',
      'staff_note': 'Staff Note',
      'severity': 'Severity',
      'low': 'Low',
      'medium': 'Medium',
      'high': 'High',
      'register_phone': 'Register with Phone',
      'phone_register_title': 'Phone Registration',
      'name': 'Full Name',
      'verify_otp': 'Verify OTP',
      'send_otp': 'Send OTP',
      'phone_hint': '+91XXXXXXXXXX',
    },
    'Hindi': {
      'phone': 'फ़ोन नंबर',
      'otp': 'ओटीपी',
      'login_btn': 'लॉगिन',
      'signup_btn': 'साइन अप',
      'get_otp': 'ओटीपी भेजें',
      'email': 'ईमेल',
      'pass': 'पासवर्ड',
      'to_signup': 'साइन अप करें',
      'to_login': 'लॉगिन करें',
      'use_otp': 'ओटीपी का उपयोग करें',
      'use_email': 'ईमेल का उपयोग करें',
      'complaints': 'शिकायतें',
      'staff_list': 'कर्मचारी सूची',
      'logout': 'लॉग आउट',
      'report': 'शिकायत दर्ज करें',
      'work_done': 'किए गए कार्य का वर्णन करें...',
      'submit': 'काम जमा करें',
      'status': 'स्थिति',
      'issue': 'समस्या',
      'satisfied': 'संतुष्ट',
      'unsatisfied': 'असंतुष्ट',
      'feedback': 'कार्य प्रतिक्रिया',
      'verify': 'जांचें',
      'reopen': 'फिर से खोलें',
      'reason': 'असंतोष का कारण',
      'select_floor': 'मंजिल चुनें',
      'ground': 'भूतल',
      'floor': 'मंजिल',
      'resolved': 'सुलझा हुआ',
      'unresolved': 'अनसुलझा',
      'assign': 'कर्मचारी नियुक्त करें',
      'reject': 'अस्वीकृत',
      'staff_note': 'कर्मचारी नोट',
      'severity': 'तीव्रता',
      'low': 'कम',
      'medium': 'मध्यम',
      'high': 'उच्च',
      'register_phone': 'फोन से रजिस्टर करें',
      'phone_register_title': 'फोन पंजीकरण',
      'name': 'पूरा नाम',
      'verify_otp': 'ओटीपी सत्यापित करें',
      'send_otp': 'ओटीपी भेजें',
      'phone_hint': '+91XXXXXXXXXX',
    },
    'Marathi': {
      'phone': 'फोन नंबर',
      'otp': 'ओटीपी',
      'login_btn': 'लॉगिन',
      'signup_btn': 'नोंदणी करा',
      'get_otp': 'ओटीपी पाठवा',
      'email': 'ईमेल पत्ता',
      'pass': 'पासवर्ड',
      'to_signup': 'नोंदणी करा',
      'to_login': 'लॉगिन करा',
      'use_otp': 'ओटीपी वापरा',
      'use_email': 'ईमेल वापरा',
      'complaints': 'तक्रारी',
      'staff_list': 'कर्मचारी यादी',
      'logout': 'लॉग आउट',
      'report': 'तक्रार नोंदवा',
      'work_done': 'केलेल्या कामाचे वर्णन करा...',
      'submit': 'काम सबमिट करा',
      'status': 'स्थिती',
      'issue': 'तक्रार',
      'satisfied': 'समाधानी',
      'unsatisfied': 'असमाधानी',
      'feedback': 'कामाचा अभिप्राय',
      'verify': 'पडताळणी',
      'reopen': 'पुन्हा उघडा',
      'reason': 'असमाधानाचे कारण',
      'select_floor': 'मजला निवडा',
      'ground': 'तळमजला',
      'floor': 'मजला',
      'resolved': 'सुटलेले',
      'unresolved': 'न सुटलेले',
      'assign': 'कर्मचारी नियुक्त करा',
      'reject': 'नाकारलेले',
      'staff_note': 'कर्मचारी टीप',
      'severity': 'गंभीरता',
      'low': 'कमी',
      'medium': 'मध्यम',
      'high': 'उच्च',
      'register_phone': 'फोनने नोंदणी करा',
      'phone_register_title': 'फोन नोंदणी',
      'name': 'पूर्ण नाव',
      'verify_otp': 'ओटीपी पडताळा',
      'send_otp': 'ओटीपी पाठवा',
      'phone_hint': '+91XXXXXXXXXX',
    },
  };

  void setLanguage(String lang) {
    selectedLang = lang;
    notifyListeners();
  }
}

LanguageProvider langManager = LanguageProvider();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const ServiceProviderApp());
}

class ServiceProviderApp extends StatefulWidget {
  const ServiceProviderApp({super.key});
  @override
  State<ServiceProviderApp> createState() => _ServiceProviderAppState();
}

class _ServiceProviderAppState extends State<ServiceProviderApp> {
  @override
  void initState() {
    super.initState();
    langManager.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hostel Management System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A237E)),
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class NotificationOverlay {
  static void show(BuildContext context, String title, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 5),
        backgroundColor: const Color(0xFF1A237E),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height - 160,
          left: 10,
          right: 10,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              message,
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

class LanguageSelector extends StatelessWidget {
  final bool isLightMode;
  const LanguageSelector({super.key, this.isLightMode = false});

  @override
  Widget build(BuildContext context) {
    Color widgetColor = isLightMode ? const Color(0xFF1A237E) : Colors.white;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: widgetColor, width: 1.5),
        borderRadius: BorderRadius.circular(8),
        color: isLightMode ? widgetColor.withOpacity(0.05) : Colors.transparent,
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: LanguageProvider.selectedLang,
          icon: Icon(Icons.translate, color: widgetColor, size: 20),
          dropdownColor: isLightMode ? Colors.white : const Color(0xFF1A237E),
          style: TextStyle(
            color: widgetColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          selectedItemBuilder: (BuildContext context) {
            return ['English', 'Hindi', 'Marathi'].map<Widget>((String item) {
              return Center(
                child: Text(item, style: TextStyle(color: widgetColor)),
              );
            }).toList();
          },
          items: ['English', 'Hindi', 'Marathi'].map((l) {
            bool isSelected = LanguageProvider.selectedLang == l;
            return DropdownMenuItem(
              value: l,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l,
                    style: TextStyle(
                      color: isLightMode
                          ? const Color(0xFF1A237E)
                          : Colors.white,
                    ),
                  ),
                  if (isSelected)
                    Icon(
                      Icons.check,
                      color: isLightMode ? Colors.green : Colors.greenAccent,
                      size: 20,
                    ),
                ],
              ),
            );
          }).toList(),
          onChanged: (v) => langManager.setLanguage(v!),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// PHONE REGISTRATION BOTTOM SHEET (SYNCING LOGIC)
// ─────────────────────────────────────────────────────────────
class PhoneRegisterSheet extends StatefulWidget {
  final String role;
  const PhoneRegisterSheet({super.key, required this.role});

  @override
  State<PhoneRegisterSheet> createState() => _PhoneRegisterSheetState();
}

class _PhoneRegisterSheetState extends State<PhoneRegisterSheet> {
  final _nameC = TextEditingController();
  final _phoneC = TextEditingController();
  final _otpC = TextEditingController();

  bool _otpSent = false;
  bool _loading = false;
  String? _verificationId;
  String _error = '';

  Future<void> _sendOtp() async {
    final phone = _phoneC.text.trim();
    if (phone.isEmpty || _nameC.text.trim().isEmpty) {
      setState(() => _error = 'Please fill name and phone number.');
      return;
    }
    setState(() {
      _loading = true;
      _error = '';
    });
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        setState(() {
          _loading = false;
          _error = e.message ?? 'Verification failed.';
        });
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          _verificationId = verificationId;
          _otpSent = true;
          _loading = false;
        });
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  Future<void> _verifyOtp() async {
    if (_verificationId == null || _otpC.text.trim().isEmpty) return;
    setState(() {
      _loading = true;
      _error = '';
    });
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: _otpC.text.trim(),
      );
      await _signInWithCredential(credential);
    } catch (e) {
      setState(() {
        _loading = false;
        _error = 'Invalid OTP. Please try again.';
      });
    }
  }

  Future<void> _signInWithCredential(PhoneAuthCredential credential) async {
    try {
      final UserCredential userCred = await FirebaseAuth.instance
          .signInWithCredential(credential);
      final String uid = userCred.user!.uid;
      final String phone = _phoneC.text.trim();
      final String name = _nameC.text.trim();

      if (widget.role == 'Staff') {
        var existingStaff = await FirebaseFirestore.instance
            .collection('staff')
            .where('phone', isEqualTo: phone)
            .get();

        if (existingStaff.docs.isNotEmpty) {
          // Just update the uid field — doc ID stays the same
          await FirebaseFirestore.instance
              .collection('staff')
              .doc(existingStaff.docs.first.id)
              .update({'uid': uid});
        } else {
          await FirebaseFirestore.instance.collection('staff').doc(uid).set({
            'name': name,
            'phone': phone,
            'specialization': 'Others',
            'uid': uid,
          }, SetOptions(merge: true));
        }
      }

      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'phone': phone,
        'name': name,
        'role': widget.role,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (mounted) {
        Navigator.pop(context);
        Widget screen = widget.role == 'Admin'
            ? const AdminDashboard()
            : StaffDashboard(staffUid: uid);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => screen),
        );
      }
    } catch (e) {
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  @override
  void dispose() {
    _nameC.dispose();
    _phoneC.dispose();
    _otpC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    final roleColor = widget.role == 'Admin'
        ? const Color(0xFF1A237E)
        : Colors.orange.shade800;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 24,
        right: 24,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Row(
            children: [
              Icon(Icons.phone_android, color: roleColor),
              const SizedBox(width: 8),
              Text(
                '${t['phone_register_title']} — ${widget.role}',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: roleColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (!_otpSent) ...[
            TextField(
              controller: _nameC,
              decoration: InputDecoration(
                labelText: t['name'],
                prefixIcon: const Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneC,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: t['phone'],
                hintText: t['phone_hint'],
                prefixIcon: const Icon(Icons.phone_outlined),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: roleColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _loading ? null : _sendOtp,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.send),
                label: Text(t['send_otp']!),
              ),
            ),
          ] else ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: roleColor.withOpacity(0.07),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle_outline, color: roleColor, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'OTP sent to ${_phoneC.text}',
                      style: TextStyle(color: roleColor, fontSize: 13),
                    ),
                  ),
                  TextButton(
                    onPressed: _loading
                        ? null
                        : () => setState(() => _otpSent = false),
                    child: const Text('Change'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _otpC,
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(
                labelText: t['otp'],
                prefixIcon: const Icon(Icons.lock_outline),
                counterText: '',
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: roleColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _loading ? null : _verifyOtp,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.verified_user_outlined),
                label: Text(t['verify_otp']!),
              ),
            ),
          ],
          if (_error.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                _error,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// LOGIN PAGE
// ─────────────────────────────────────────────────────────────
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _activeRole = 'Student';
  bool _isSignUp = false;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleAction() async {
    try {
      if (_isSignUp) {
        UserCredential userCred = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
              email: _emailController.text.trim(),
              password: _passwordController.text.trim(),
            );
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userCred.user!.uid)
            .set({
              'email': _emailController.text.trim(),
              'role': _activeRole,
              'createdAt': FieldValue.serverTimestamp(),
            });
        _routeUser(userCred.user!.uid);
      } else {
        UserCredential user = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
              email: _emailController.text.trim(),
              password: _passwordController.text.trim(),
            );
        _routeUser(user.user!.uid);
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  void _routeUser(String uid) async {
    DocumentSnapshot userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get();
    if (userDoc.exists) {
      final data = userDoc.data() as Map<String, dynamic>;
      _navigateToDashboard(roleOverride: data['role'], uidOverride: uid);
    }
  }

  void _navigateToDashboard({String? roleOverride, String? uidOverride}) {
    String role = roleOverride ?? _activeRole;
    String uid = uidOverride ?? FirebaseAuth.instance.currentUser?.uid ?? "";
    Widget screen = (role == 'Admin')
        ? const AdminDashboard()
        : (role == 'Staff')
        ? StaffDashboard(staffUid: uid)
        : const StudentDashboard();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (c) => screen),
    );
  }

  void _openPhoneRegister() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => PhoneRegisterSheet(role: _activeRole),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    final bool isAdminOrStaff = _activeRole != 'Student';

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              children: [
                Image.asset('assets/logo.png', height: 80),
                const Text(
                  "HostelConnect", // change this name to whatever you want
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E),
                  ),
                ),
                const SizedBox(height: 30),
                const LanguageSelector(isLightMode: true),
                const SizedBox(height: 20),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'Admin', label: Text('Admin')),
                    ButtonSegment(value: 'Staff', label: Text('Staff')),
                    ButtonSegment(value: 'Student', label: Text('Student')),
                  ],
                  selected: {_activeRole},
                  onSelectionChanged: (v) => setState(() {
                    _activeRole = v.first;
                    _isSignUp = false;
                  }),
                ),
                const SizedBox(height: 30),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(labelText: t['email']),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: t['pass']),
                ),
                TextButton(
                  onPressed: () => setState(() => _isSignUp = !_isSignUp),
                  child: Text(_isSignUp ? t['to_login']! : t['to_signup']!),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1A237E),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                    onPressed: _handleAction,
                    child: Text(_isSignUp ? t['signup_btn']! : t['login_btn']!),
                  ),
                ),
                if (isAdminOrStaff) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Color(0xFF1A237E),
                          width: 1.5,
                        ),
                        foregroundColor: const Color(0xFF1A237E),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: _openPhoneRegister,
                      icon: const Icon(Icons.phone_android, size: 20),
                      label: Text(t['register_phone']!),
                    ),
                  ),
                ],
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// ADMIN DASHBOARD
// ─────────────────────────────────────────────────────────────
class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});
  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _timeFilter = 'Today';
  bool _showResolved = false;
  bool _isFirstLoad = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    FirebaseFirestore.instance.collection('complaints').snapshots().listen((
      snapshot,
    ) {
      if (_isFirstLoad) {
        _isFirstLoad = false;
        return;
      }
      if (!mounted) return;
      for (var change in snapshot.docChanges) {
        if (change.type == DocumentChangeType.modified) {
          var data = change.doc.data() as Map;
          if (data['status'] == 'In Progress' &&
              data['staffResolutionNote'] != null) {
            NotificationOverlay.show(
              context,
              "Student Unsatisfied!",
              "Fix rejected by student.",
            );
          }
        }
      }
    });
  }

  void _showAssignStaffSheet(String complaintId) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    showModalBottomSheet(
      context: context,
      builder: (context) => StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('staff').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const LinearProgressIndicator();
          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  t['assign']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              ...snapshot.data!.docs.map((doc) {
                final staffData = doc.data() as Map<String, dynamic>;
                return ListTile(
                  title: Text(staffData['name'] ?? "Staff"),
                  subtitle: Text(staffData['specialization'] ?? ""),
                  onTap: () {
                    // LINKING COMPLAINT BY STAFF UID
                    FirebaseFirestore.instance
                        .collection('complaints')
                        .doc(complaintId)
                        .update({
                          'status': 'In Progress',
                          // Change this line in _showAssignStaffSheet's onTap:
                          'assignedStaffId': doc
                              .id, // Use Firestore doc ID, not uid// fallback to doc.id // Crucial for syncing
                        });
                    Navigator.pop(context);
                  },
                );
              }),
            ],
          );
        },
      ),
    );
  }

  void _showAddStaffSheet() {
    final nameC = TextEditingController();
    final phoneC = TextEditingController();
    final emailC = TextEditingController();
    final passC = TextEditingController();
    String spec = 'Electrician';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Register New Staff",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextField(
                controller: nameC,
                decoration: const InputDecoration(labelText: "Full Name"),
              ),
              TextField(
                controller: phoneC,
                decoration: const InputDecoration(labelText: "Phone No"),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: emailC,
                decoration: const InputDecoration(labelText: "Email Address"),
              ),
              TextField(
                controller: passC,
                decoration: const InputDecoration(labelText: "Password"),
                obscureText: true,
              ),
              DropdownButtonFormField<String>(
                initialValue: spec,
                items:
                    [
                          'Electrician',
                          'Plumbing',
                          'Cleaning',
                          'Carpentry',
                          'Others',
                        ]
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                onChanged: (v) => setSheetState(() => spec = v!),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (emailC.text.isEmpty || passC.text.isEmpty) return;
                  try {
                    UserCredential cred = await FirebaseAuth.instance
                        .createUserWithEmailAndPassword(
                          email: emailC.text.trim(),
                          password: passC.text.trim(),
                        );
                    await FirebaseFirestore.instance
                        .collection('users')
                        .doc(cred.user!.uid)
                        .set({'email': emailC.text.trim(), 'role': 'Staff'});
                    // SYNC POINT: Create record with phone and UID
                    await FirebaseFirestore.instance
                        .collection('staff')
                        .doc(cred.user!.uid)
                        .set({
                          'name': nameC.text.trim(),
                          'phone': phoneC.text.trim(),
                          'specialization': spec,
                          'email': emailC.text.trim(),
                          'uid': cred.user!.uid,
                        });
                    Navigator.pop(context);
                  } catch (e) {
                    print(e);
                  }
                },
                child: const Text("Create Staff Account"),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin"),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        actions: [
          const LanguageSelector(),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const LoginPage()),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
          tabs: [
            Tab(
              icon: const Icon(Icons.report_problem_outlined, size: 18),
              text: t['complaints'],
            ),
            Tab(
              icon: const Icon(Icons.people_outline, size: 18),
              text: t['staff_list'],
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DropdownButton<String>(
                      value: _timeFilter,
                      items: ['Today', 'Weekly', 'Monthly', 'All']
                          .map(
                            (s) => DropdownMenuItem(value: s, child: Text(s)),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _timeFilter = v!),
                    ),
                    FilterChip(
                      label: Text(
                        _showResolved ? t['resolved']! : t['unresolved']!,
                      ),
                      selected: _showResolved,
                      onSelected: (v) => setState(() => _showResolved = v),
                    ),
                  ],
                ),
              ),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('complaints')
                    .orderBy('timestamp', descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) return const LinearProgressIndicator();
                  var filteredDocs = snapshot.data!.docs.where((doc) {
                    final data = doc.data() as Map<String, dynamic>;
                    bool matchesStatus = _showResolved
                        ? (data['status'] == 'Resolved')
                        : (data['status'] != 'Resolved');
                    if (!matchesStatus) return false;
                    if (_timeFilter == 'All') return true;
                    Timestamp? ts = data['timestamp'] as Timestamp?;
                    if (ts == null) return false;
                    DateTime dt = ts.toDate();
                    DateTime now = DateTime.now();
                    if (_timeFilter == 'Today')
                      return dt.day == now.day && dt.month == now.month;
                    if (_timeFilter == 'Weekly')
                      return now.difference(dt).inDays <= 7;
                    if (_timeFilter == 'Monthly') return dt.month == now.month;
                    return true;
                  }).toList();
                  return Expanded(
                    child: ListView(
                      children: [
                        AdminAnalyticsChart(
                          docs: snapshot.data!.docs,
                          filter: _timeFilter,
                        ),
                        const Divider(),
                        ...filteredDocs.map(
                          (doc) => ProfessionalComplaintCard(
                            data: doc.data() as Map<String, dynamic>,
                            trailing: _showResolved
                                ? null
                                : IconButton(
                                    icon: const Icon(Icons.assignment_ind),
                                    onPressed: () =>
                                        _showAssignStaffSheet(doc.id),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance.collection('staff').snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const LinearProgressIndicator();
              return ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, i) {
                  final staffData =
                      snapshot.data!.docs[i].data() as Map<String, dynamic>;
                  return ListTile(
                    title: Text(staffData['name'] ?? ""),
                    subtitle: Text(staffData['specialization'] ?? ""),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await FirebaseFirestore.instance
                            .collection('staff')
                            .doc(snapshot.data!.docs[i].id)
                            .delete();
                        await FirebaseFirestore.instance
                            .collection('users')
                            .doc(snapshot.data!.docs[i].id)
                            .delete();
                      },
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddStaffSheet,
        child: const Icon(Icons.person_add),
      ),
    );
  }
}

class AdminAnalyticsChart extends StatelessWidget {
  final List<QueryDocumentSnapshot> docs;
  final String filter;
  const AdminAnalyticsChart({
    super.key,
    required this.docs,
    required this.filter,
  });

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    var filteredDocs = docs.where((doc) {
      if (filter == 'All') return true;
      final data = doc.data() as Map<String, dynamic>;
      Timestamp? ts = data['timestamp'] as Timestamp?;
      if (ts == null) return false;
      DateTime d = ts.toDate();
      if (filter == 'Today') return d.day == now.day && d.month == now.month;
      if (filter == 'Weekly') return now.difference(d).inDays <= 7;
      if (filter == 'Monthly') return d.month == now.month;
      return true;
    }).toList();

    int resolved = filteredDocs.where((d) => d['status'] == 'Resolved').length;
    int unresolved = filteredDocs
        .where(
          (d) => ['Pending', 'In Progress', 'Completed'].contains(d['status']),
        )
        .length;
    int rejected = filteredDocs.where((d) => d['status'] == 'Rejected').length;
    int highest = [
      resolved,
      unresolved,
      rejected,
    ].reduce((a, b) => a > b ? a : b);
    double maxY = highest < 5 ? 5 : (highest + 2).toDouble();

    return Container(
      height: 220,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        children: [
          const Text(
            "Analytics Overview",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A237E),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: BarChart(
              BarChartData(
                maxY: maxY,
                alignment: BarChartAlignment.spaceAround,
                titlesData: FlTitlesData(
                  show: true,
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (v, m) {
                        const labels = ['Resolved', 'Unresolved', 'Rejected'];
                        return v.toInt() >= 0 && v.toInt() < labels.length
                            ? Text(
                                labels[v.toInt()],
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : const SizedBox.shrink();
                      },
                    ),
                  ),
                ),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: [
                  BarChartGroupData(
                    x: 0,
                    barRods: [
                      BarChartRodData(
                        toY: resolved.toDouble(),
                        color: Colors.green,
                        width: 20,
                      ),
                    ],
                  ),
                  BarChartGroupData(
                    x: 1,
                    barRods: [
                      BarChartRodData(
                        toY: unresolved.toDouble(),
                        color: Colors.orange,
                        width: 20,
                      ),
                    ],
                  ),
                  BarChartGroupData(
                    x: 2,
                    barRods: [
                      BarChartRodData(
                        toY: rejected.toDouble(),
                        color: Colors.red,
                        width: 20,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StaffDashboard extends StatefulWidget {
  final String staffUid;
  const StaffDashboard({super.key, required this.staffUid});
  @override
  State<StaffDashboard> createState() => _StaffDashboardState();
}

class _StaffDashboardState extends State<StaffDashboard> {
  bool _isFirstLoad = true;
  String? _staffDocId;

  @override
  void initState() {
    super.initState();
    _resolveStaffDocId();
  }

  Future<void> _resolveStaffDocId() async {
    // Try 1: Find staff doc where 'uid' field == authUID
    var byUid = await FirebaseFirestore.instance
        .collection('staff')
        .where('uid', isEqualTo: widget.staffUid)
        .get();

    if (byUid.docs.isNotEmpty) {
      setState(() => _staffDocId = byUid.docs.first.id);
      _listenForNotifications(byUid.docs.first.id);
      return;
    }

    // Try 2: Fallback — doc ID itself is the authUID (email-registered staff)
    var byDocId = await FirebaseFirestore.instance
        .collection('staff')
        .doc(widget.staffUid)
        .get();

    if (byDocId.exists) {
      await FirebaseFirestore.instance
          .collection('staff')
          .doc(widget.staffUid)
          .update({'uid': widget.staffUid});
      setState(() => _staffDocId = widget.staffUid);
      _listenForNotifications(widget.staffUid);
      return;
    }

    // Try 3: Match via phone number in users collection
    var userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(widget.staffUid)
        .get();

    if (userDoc.exists) {
      final phone = (userDoc.data() as Map)['phone'];
      if (phone != null) {
        var byPhone = await FirebaseFirestore.instance
            .collection('staff')
            .where('phone', isEqualTo: phone)
            .get();
        if (byPhone.docs.isNotEmpty) {
          await byPhone.docs.first.reference.update({'uid': widget.staffUid});
          setState(() => _staffDocId = byPhone.docs.first.id);
          _listenForNotifications(byPhone.docs.first.id);
          return;
        }
      }
    }

    // Final fallback
    setState(() => _staffDocId = widget.staffUid);
  }

  void _listenForNotifications(String docId) {
    FirebaseFirestore.instance
        .collection('complaints')
        .where('assignedStaffId', isEqualTo: docId)
        .snapshots()
        .listen((snapshot) {
          if (_isFirstLoad) {
            _isFirstLoad = false;
            return;
          }
          if (!mounted) return;
          for (var change in snapshot.docChanges) {
            if (change.type == DocumentChangeType.modified) {
              var data = change.doc.data() as Map;
              if (data['status'] == 'In Progress' &&
                  data['staffResolutionNote'] != null) {
                NotificationOverlay.show(
                  context,
                  "Work Rejected",
                  "Student rejected fix.",
                );
              }
            }
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Staff Portal"),
        backgroundColor: Colors.orange.shade800,
        foregroundColor: Colors.white,
        actions: [
          const LanguageSelector(),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const LoginPage()),
            ),
          ),
        ],
      ),
      body: _staffDocId == null
          ? const Center(child: CircularProgressIndicator())
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('complaints')
                  .where('assignedStaffId', isEqualTo: _staffDocId)
                  .where('status', isEqualTo: 'In Progress')
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData)
                  return const Center(child: CircularProgressIndicator());
                return ListView.builder(
                  itemCount: snapshot.data!.docs.length,
                  itemBuilder: (c, i) {
                    final docId = snapshot.data!.docs[i].id;
                    final noteC = TextEditingController();
                    return Card(
                      margin: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          ProfessionalComplaintCard(
                            data:
                                snapshot.data!.docs[i].data()
                                    as Map<String, dynamic>,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextField(
                              controller: noteC,
                              decoration: InputDecoration(
                                hintText: t['work_done'],
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              if (noteC.text.isEmpty) return;
                              await FirebaseFirestore.instance
                                  .collection('complaints')
                                  .doc(docId)
                                  .update({
                                    'status': 'Completed',
                                    'staffResolutionNote': noteC.text.trim(),
                                    'resolvedAt': FieldValue.serverTimestamp(),
                                  });
                            },
                            child: Text(t['submit']!),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});
  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  bool _showMyComplaints = true;
  File? _selectedImage;
  final _roomC = TextEditingController();
  final _descC = TextEditingController();
  bool _isFirstLoad = true;

  @override
  void initState() {
    super.initState();
    FirebaseFirestore.instance
        .collection('complaints')
        .where('userId', isEqualTo: FirebaseAuth.instance.currentUser?.uid)
        .snapshots()
        .listen((snapshot) {
          if (_isFirstLoad) {
            _isFirstLoad = false;
            return;
          }
          if (!mounted) return;
          for (var change in snapshot.docChanges) {
            if (change.type == DocumentChangeType.modified &&
                change.doc['status'] == 'Completed') {
              NotificationOverlay.show(
                context,
                "Task Completed!",
                "Please verify the work.",
              );
            }
          }
        });
  }

  Future<void> _pickImage(StateSetter setModalState) async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 50,
    );
    if (pickedFile != null)
      setModalState(() => _selectedImage = File(pickedFile.path));
  }

  void _showFeedbackDialog(String docId) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(t['feedback']!),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(c);
              final unsatC = TextEditingController();
              showDialog(
                context: context,
                builder: (c2) => AlertDialog(
                  title: Text(t['reason']!),
                  content: TextField(controller: unsatC),
                  actions: [
                    ElevatedButton(
                      onPressed: () async {
                        await FirebaseFirestore.instance
                            .collection('complaints')
                            .doc(docId)
                            .update({
                              'status': 'In Progress',
                              'description': 'REJECTED: ${unsatC.text.trim()}',
                              'staffResolutionNote': null,
                            });
                        if (mounted) Navigator.pop(c2);
                      },
                      child: Text(t['submit']!),
                    ),
                  ],
                ),
              );
            },
            child: Text(
              t['unsatisfied']!,
              style: const TextStyle(color: Colors.red),
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              await FirebaseFirestore.instance
                  .collection('complaints')
                  .doc(docId)
                  .update({'status': 'Resolved'});
              if (mounted) Navigator.pop(c);
            },
            child: Text(t['satisfied']!),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        actions: [
          const LanguageSelector(),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => const LoginPage()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 80,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _quickAction("Water", Icons.water_drop, "Plumbing"),
                _quickAction("Power", Icons.bolt, "Electrician"),
                _quickAction("Cleaning", Icons.cleaning_services, "Cleaning"),
                _quickAction("Wifi", Icons.wifi, "Others"),
              ],
            ),
          ),
          SegmentedButton<bool>(
            segments: [
              ButtonSegment(value: true, label: Text(t['complaints']!)),
              const ButtonSegment(value: false, label: Text('Community')),
            ],
            selected: {_showMyComplaints},
            onSelectionChanged: (v) =>
                setState(() => _showMyComplaints = v.first),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('complaints')
                  .orderBy('timestamp', descending: true)
                  .snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const LinearProgressIndicator();
                var docs = snapshot.data!.docs
                    .where(
                      (doc) =>
                          ((doc.data() as Map)['userId'] ==
                              FirebaseAuth.instance.currentUser?.uid) ==
                          _showMyComplaints,
                    )
                    .toList();
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (c, i) {
                    var data = docs[i].data() as Map<String, dynamic>;
                    return ProfessionalComplaintCard(
                      data: data,
                      trailing: (data['status'] == 'Completed')
                          ? ElevatedButton(
                              onPressed: () => _showFeedbackDialog(docs[i].id),
                              child: Text(t['verify']!),
                            )
                          : null,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context),
        label: Text(t['report']!),
        icon: const Icon(Icons.add_a_photo),
      ),
    );
  }

  Widget _quickAction(String t, IconData i, String cat) => GestureDetector(
    onTap: () {
      showDialog(
        context: context,
        builder: (c) => SimpleDialog(
          title: const Text("Select Floor"),
          children: List.generate(
            8,
            (index) => SimpleDialogOption(
              onPressed: () async {
                await FirebaseFirestore.instance.collection('complaints').add({
                  'roomNumber': index == 0 ? 'Ground' : '$index Floor',
                  'category': cat,
                  'priority': 'Medium',
                  'description': 'Quick Report: $t',
                  'status': 'Pending',
                  'timestamp': FieldValue.serverTimestamp(),
                  'userId':
                      FirebaseAuth.instance.currentUser?.uid ?? "Anonymous",
                });
                if (mounted) Navigator.pop(c);
              },
              child: Text(index == 0 ? 'Ground Floor' : '$index Floor'),
            ),
          ),
        ),
      );
    },
    child: Container(
      width: 70,
      margin: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(i, size: 20),
          Text(t, style: const TextStyle(fontSize: 10)),
        ],
      ),
    ),
  );

  void _openForm(BuildContext context) {
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    String priority = 'Medium';
    String cat = 'Electrician';
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 24,
            right: 24,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () => _pickImage(setModalState),
                child: Container(
                  height: 100,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: _selectedImage != null
                      ? Image.file(_selectedImage!, fit: BoxFit.cover)
                      : const Icon(Icons.camera_alt, size: 40),
                ),
              ),
              TextField(
                controller: _roomC,
                decoration: const InputDecoration(labelText: "Room No"),
              ),
              DropdownButtonFormField<String>(
                initialValue: cat,
                items:
                    [
                          'Electrician',
                          'Plumbing',
                          'Cleaning',
                          'Carpentry',
                          'Others',
                        ]
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                onChanged: (v) => cat = v!,
              ),
              Text(
                t['severity']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'Low', label: Text(t['low']!)),
                  ButtonSegment(value: 'Medium', label: Text(t['medium']!)),
                  ButtonSegment(value: 'Critical', label: Text(t['high']!)),
                ],
                selected: {priority},
                onSelectionChanged: (v) =>
                    setModalState(() => priority = v.first),
              ),
              TextField(
                controller: _descC,
                decoration: const InputDecoration(labelText: "Description"),
              ),
              ElevatedButton(
                onPressed: () async {
                  await FirebaseFirestore.instance
                      .collection('complaints')
                      .add({
                        'roomNumber': _roomC.text,
                        'category': cat,
                        'priority': priority,
                        'description': _descC.text,
                        'status': 'Pending',
                        'timestamp': FieldValue.serverTimestamp(),
                        'userId': FirebaseAuth.instance.currentUser?.uid,
                        'imageUrl': _selectedImage?.path,
                      });
                  if (mounted) Navigator.pop(context);
                },
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfessionalComplaintCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final Widget? trailing;
  const ProfessionalComplaintCard({
    super.key,
    required this.data,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    String? imgPath = data['imageUrl'];
    String? staffNote = data['staffResolutionNote'];
    final t = LanguageProvider.localized[LanguageProvider.selectedLang]!;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 5,
              color:
                  (data['priority'] == 'Critical' || data['priority'] == 'High')
                  ? Colors.red
                  : Colors.orange,
            ),
            const SizedBox(width: 10),
            if (imgPath != null && imgPath.isNotEmpty)
              GestureDetector(
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => Dialog(child: Image.file(File(imgPath))),
                ),
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: FileImage(File(imgPath)),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${data['category'] ?? "Issue"} - ${data['roomNumber'] ?? "N/A"}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "${t['status']}: ${data['status'] ?? "Pending"}\n${t['issue']}: ${data['description'] ?? ""}${staffNote != null ? '\n${t['staff_note']}: $staffNote' : ''}",
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}
