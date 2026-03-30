import 'package:flutter/material.dart';

class DonutInfo extends StatelessWidget {
  const DonutInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6F2),
      body: Column(
        children: [
          Expanded(
            flex: 3, 
            child: Stack(
              children: [
                Positioned(
                  left: 20,
                  top: 50,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context); 
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new, 
                        size: 18, 
                        color: Color(0xFF174C4F)
                      ),
                    ),
                  ),
                ),
                Center(
                  child: SizedBox(
                    width: 220,
                    height: 236,
                    child: Image.asset(
                      "assets/images/pumpkin_spice.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: double.infinity, 
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(30, 35, 30, 0),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pumpkin Spice',
                  style: TextStyle(
                    color: Color(0xFF174C4F),
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Glazed old fashioned pumpkin spice cake donut • 410 cal',
                  style: TextStyle(
                    color: Color(0xFF174C4F),
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 30),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            decoration: const BoxDecoration(
              color: Color(0xFFFFF6F2),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                topRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Price',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        Text(
                          '\$ 4.00',
                          style: TextStyle(
                            color: Color(0xFF174C4F),
                            fontSize: 20,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF9666),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Add to cart',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}