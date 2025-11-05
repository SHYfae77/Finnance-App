import 'package:flutter/material.dart';

class AtmCard extends StatefulWidget {
  final String bankName;
  final String cardNumber;
  final String balance;
  final Color color1;
  final Color color2;
  final String bankLogo;

  const AtmCard({
    super.key,
    required this.bankName,
    required this.cardNumber,
    required this.balance,
    required this.color1,
    required this.color2,
    required this.bankLogo,
  });

  @override
  State<AtmCard> createState() => _AtmCardState();
}

class _AtmCardState extends State<AtmCard> with SingleTickerProviderStateMixin {
  late final AnimationController _shineCtrl;

  @override
  void initState() {
    super.initState();
    _shineCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: false);
  }

  @override
  void dispose() {
    _shineCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width * 0.72;

    return AnimatedBuilder(
      animation: _shineCtrl,
      builder: (context, child) {
        // posisi kilau bergerak
        final double shimmerPosition = _shineCtrl.value * 2 - 1; // dari -1 ke +1
        return Stack(
          alignment: Alignment.center,
          children: [
            // kartu utama
            Container(
              width: width,
              height: 160,
              margin: const EdgeInsets.only(right: 14, bottom: 6),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [widget.color1, widget.color2],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.color2.withOpacity(0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          widget.bankLogo,
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 40,
                            height: 40,
                            color: Colors.white30,
                            child: const Icon(Icons.account_balance, color: Colors.white),
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.more_horiz, color: Colors.white70),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    widget.balance,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.cardNumber,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            // efek kilau beranimasi
            Transform.rotate(
              angle: 0.5, // sedikit miring biar realistis
              child: FractionalTranslation(
                translation: Offset(shimmerPosition, 0),
                child: Container(
                  width: width * 0.6,
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.0),
                        Colors.white.withOpacity(0.25),
                        Colors.white.withOpacity(0.0),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
