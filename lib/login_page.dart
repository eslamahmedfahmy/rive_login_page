// ignore_for_file: deprecated_member_use
import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:rive/rive.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _showPassword = false;

  Timer? _navigationTimer;

  File? _riveFile;
  RiveWidgetController? _controller;
  BooleanInput? _isChecking;
  BooleanInput? _isHandsUp;
  TriggerInput? _trigSuccess;
  TriggerInput? _trigFail;

  @override
  void initState() {
    super.initState();
    _loadAnimation();
  }

  /// Loads the bear animation. If it can't be loaded the form still works,
  /// it just has no animation above it.
  Future<void> _loadAnimation() async {
    try {
      final file = await File.asset(
        'assets/login.riv',
        riveFactory: Factory.rive,
      );
      if (file == null) return;
      if (!mounted) {
        file.dispose();
        return;
      }
      final controller = RiveWidgetController(
        file,
        stateMachineSelector: StateMachineSelector.byName('Login Machine'),
      );
      final machine = controller.stateMachine;
      // login.riv is driven by state machine inputs (it has no view model),
      // so the deprecated input API is the only way to control it.
      setState(() {
        _riveFile = file;
        _controller = controller;
        _isChecking = machine.boolean('isChecking');
        _isHandsUp = machine.boolean('isHandsUp');
        _trigSuccess = machine.trigger('trigSuccess');
        _trigFail = machine.trigger('trigFail');
      });
    } catch (error) {
      debugPrint('Could not load the login animation: $error');
    }
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    _isChecking?.dispose();
    _isHandsUp?.dispose();
    _trigSuccess?.dispose();
    _trigFail?.dispose();
    _controller?.dispose();
    _riveFile?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: const Color(0xffD6E2EA),
      body: SingleChildScrollView(
        child: SizedBox(
          height: size.height,
          width: size.width,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 300,
                  width: size.width,
                  child: _controller == null
                      ? null
                      : RiveWidget(controller: _controller!),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _emailController,
                  onChanged: (value) {
                    _isHandsUp?.value = false;
                    _isChecking?.value = true;
                  },
                  onEditingComplete: () {
                    setState(() {
                      _isChecking?.value = false;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Email",
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _passwordController,
                  obscureText: !_showPassword,
                  onChanged: (value) {
                    _isChecking?.value = false;
                    _isHandsUp?.value = true;
                  },
                  onEditingComplete: () {
                    setState(() {
                      _isHandsUp?.value = false;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Password",
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _showPassword = !_showPassword;
                          _isHandsUp?.value = !_showPassword;
                        });
                      },
                      icon: Icon(_showPassword
                          ? Icons.visibility_off
                          : Icons.visibility),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text('Forgot Password?'),
                ),
                const SizedBox(height: 10),
                MaterialButton(
                  minWidth: size.width,
                  height: 50,
                  color: Colors.purple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onPressed: () {
                    if (_emailController.text.isNotEmpty &&
                        _passwordController.text.isNotEmpty) {
                      setState(() {
                        _isChecking?.value = false;
                        _trigSuccess?.fire();
                      });
                      // Simulate a delay before navigating to the home page
                      _navigationTimer?.cancel();
                      _navigationTimer = Timer(const Duration(seconds: 3), () {
                        if (!mounted) return;
                        Navigator.pushNamed(context, "/HomePage");
                      });
                    } else {
                      setState(() {
                        _isChecking?.value = false;
                        _trigFail?.fire();
                      });
                    }
                  },
                  child: const Text(
                    "Login",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: size.width,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Don\'t have an account?'),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Register',
                          style: TextStyle(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
