import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
    _ctrl.forward();

    Timer(const Duration(milliseconds: 2000), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Gambar logo/network (ikon bebas hak cipta)
    const logoUrl = 'https://cdn-icons-png.flaticon.com/512/2331/2331941.png';
    const bg =
        'https://images.unsplash.com/photo-1529070538774-1843cb3265df?auto=format&fit=crop&w=1400&q=60';

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(bg, fit: BoxFit.cover),
          Container(color: Colors.deepPurple.withOpacity(0.55)),
          Center(
            child: FadeTransition(
              opacity: _fade,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  // gunakan Image.network supaya konsisten
                  SizedBox(
                    height: 110,
                    width: 110,
                    child: Image(
                      image: NetworkImage(logoUrl),
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: 18),
                  Text(
                    'Finance Mate',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Smart. Simple. Secure.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
