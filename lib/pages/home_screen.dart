import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeScreenDonuts extends StatelessWidget {
  const HomeScreenDonuts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6F2),
      body: SingleChildScrollView(
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: 414,
            height: 896,
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              color: const Color(0xFFFFF6F2),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(40),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  left: 20,
                  top: 70,
                  child: SizedBox(
                    width: 366,
                    child: Text.rich(
                      TextSpan(
                        children: [
                          const TextSpan(
                            text: 'NEW ',
                            style: TextStyle(
                              color: Color(0xFF174C4F),
                              fontSize: 20,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                          const TextSpan(
                            text: 'Pumpkin Spice donut!',
                            style: TextStyle(
                              color: Color(0xFF174C4F),
                              fontSize: 20,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Positioned(
                  left: 24,
                  top: 130,
                  child: const Text(
                    'Featured',
                    style: TextStyle(
                      color: Color(0xFF174C4F),
                      fontSize: 12,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.60,
                    ),
                  ),
                ),

                Positioned(
                  left: 24,
                  top: 180,
                  child: _buildFeaturedStackCard(
                    name: 'Pumpkin Spice',
                    price: '\$ 4.00',
                    imagePath: 'assets/images/pumpkin_spice.png',
                  ),
                ),

                Positioned(
                  left: 153,
                  top: 499,
                  child: Container(
                    width: 110,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                      color: const Color(0xFFFF9666),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Donuts',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  left: 25,
                  top: 569,
                  child: Column(
                    children: [
                      _buildDonutRow(
                        'Rasberry Vanilla',
                        'assets/images/rasberry_vanilla.png',
                      ),
                    ],
                  ),
                ),

                Positioned(
                  left: 0,
                  top: 816,
                  child: Container(
                    width: 414,
                    height: 80,
                    color: Colors.transparent,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SvgPicture.asset(
                          'assets/images/home.svg',
                          width: 35,
                          height: 35,
                        ),
                        SvgPicture.asset(
                          'assets/images/cart.svg',
                          width: 32,
                          height: 32,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedStackCard({
    required String name,
    required String price,
    required String imagePath,
  }) {
    return Container(
      width: 175,
      height: 230,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        shadows: const [
          BoxShadow(
            color: Color(0x3FE2CDC3),
            blurRadius: 4,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            width: 120,
            height: 120,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.fastfood, size: 60, color: Colors.orange),
          ),
          const SizedBox(height: 10),
          Text(
            name,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          Text(
            price,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonutRow(String name, String imagePath) {
    return Container(
      width: 366,
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Image.asset(
            imagePath,
            width: 60,
            height: 60,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.cookie, size: 40, color: Colors.pink),
          ),
          const SizedBox(width: 20),
          Text(
            name,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF174C4F),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}