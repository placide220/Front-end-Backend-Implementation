import 'package:flutter/material.dart';
import '../../../core/services/service_locator.dart';
import '../../../core/usecase/usecase.dart';
import '../../features/auth/domain/usecases/get_current_user_usecase.dart';
import '../main_navigation/main_navigation_page.dart';
import 'welcome_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    final getCurrentUserUseCase = sl<GetCurrentUserUseCase>();
    final result = await getCurrentUserUseCase(NoParams());

    result.fold(
      (_) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const WelcomePage()),
        );
      },
      (user) {
        if (user != null) {
          // User is logged in! Navigate directly to MainNavigationPage
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => MainNavigationPage(user: user)),
          );
        } else {
          // No user session stored, navigate to WelcomePage
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const WelcomePage()),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF1E5631),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.eco_rounded, size: 96, color: Colors.white),
            SizedBox(height: 24),
            Text(
              'AgroSafe',
              style: TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Ubwitegure bw’Ubuhinzi n’Ikirere',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: 32),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
