import 'package:flutter/material.dart';

class Menuitems extends StatelessWidget {
  const Menuitems({super.key});

  final List<Map<String, dynamic>> menuItems = const [
    {'icon': Icons.account_balance, 'label': 'Profil Desa'},
    {'icon': Icons.landscape, 'label': 'Wisata'},
    {'icon': Icons.headset_mic, 'label': 'Layanan Desa'},
    {'icon': Icons.apartment, 'label': 'Infrastruktur'},
    {'icon': Icons.monetization_on, 'label': 'Pendapatan'},
    {'icon': Icons.bar_chart, 'label': 'Statistik'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: menuItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // 3 kolom
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1, // biar bentuknya kotak
        ),
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  item['icon'],
                  color: Colors.blue[900],
                  size: 36,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                item['label'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
