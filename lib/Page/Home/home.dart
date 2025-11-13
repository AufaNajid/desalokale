import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:desalokale/Page/Home/widget/ProfileandLocation.dart';
import 'package:desalokale/Page/Home/widget/Searchbar.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final CarouselController _carouselController = CarouselController();
  int _currentIndex = 0;

  double screenWidth(BuildContext context) => MediaQuery.of(context).size.width;

  final List<Map<String, dynamic>> menuItems = [
    {'icon': Icons.account_balance, 'label': 'Profil Desa'},
    {'icon': Icons.landscape, 'label': 'Wisata'},
    {'icon': Icons.headset_mic, 'label': 'Layanan Desa'},
    {'icon': Icons.apartment, 'label': 'Infrastruktur'},
    {'icon': Icons.monetization_on, 'label': 'Pendapatan'},
    {'icon': Icons.bar_chart, 'label': 'Statistik'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF018AC0).withOpacity(0.2),
              const Color(0xFFFFFFFF).withOpacity(0.6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            // === Header ===
            Container(
              width: double.infinity,
              height: 100,
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 8.0,
                left: 16.0,
                right: 16.0,
                bottom: 8.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: ProfileAndLocation()),
                  const SizedBox(width: 8),
                  Searchbar(),
                ],
              ),
            ),

            const SizedBox(height: 10),

            CarouselSlider(
              items: [
                'assets/images/carousel1.png',
                'assets/images/carousel2.png',
              ].map((item) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    item,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
              options: CarouselOptions(
                height: screenWidth(context) * 0.45,
                autoPlay: true,
                enlargeCenterPage: true,
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
            ),

            const SizedBox(height: 15),

            // === Indicator Carousel ===
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < 2; i++)
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                      _currentIndex == i ? Colors.black87 : Colors.black26,
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 20),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: menuItems.length,
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return Container(
                    width: 90,
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: InkWell(
                      onTap: () {
                      },
                      borderRadius: BorderRadius.circular(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(item['icon'], size: 32, color: Colors.blueGrey),
                          const SizedBox(height: 6),
                          Text(
                            item['label'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10,),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.centerLeft,
              child: const Text(
                "Jadwal Kegiatan",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
