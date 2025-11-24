import 'package:flutter/material.dart';
import 'newPage.dart';

class ListViewDemo extends StatefulWidget {
  const ListViewDemo({super.key});

  @override
  State<ListViewDemo> createState() => _ListViewDemoState();
}

class _ListViewDemoState extends State<ListViewDemo> {
  final List<Map<String, String>> places = [
    {"name": "France", "price": "1200", "img": "assets/france.jpg"},
    {"name": "Japan", "price": "1500", "img": "assets/japan.jpg"},
    {"name": "Lebanon", "price": "8000", "img": "assets/lebanon.jpg"},
    {"name": "Turkey", "price": "1000", "img": "assets/turkey.jpg"},
    {"name": "Italy", "price": "900", "img": "assets/italy.jpg"},
    {"name": "Greece", "price": "1300", "img": "assets/greece.jpg"},
    {"name": "Brazil", "price": "800", "img": "assets/brazil.jpg"},
    {"name": "Egypt", "price": "500", "img": "assets/egypt.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text(
            'Travel Destinations',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16, top: 8),
            child: Icon(
              Icons.airplanemode_active,
              color: Colors.white,
              size: 26,
            ),
          ),
        ],
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF5D54A4),
              Color(0xFF9A57BD),
              Color(0xFFF28EC4),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.only(top: 90),
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            itemCount: places.length,
            separatorBuilder: (_, __) => const SizedBox(height: 18),
            itemBuilder: (context, index) {
              return _buildPlaceTile(context, places[index]);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceTile(BuildContext context, Map<String, String> place) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.20),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 6,
            offset: const Offset(1, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.asset(
            place["img"]!,
            width: 58,
            height: 58,
            fit: BoxFit.cover,
          ),
        ),

        title: Text(
          place["name"]!,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        subtitle: Text(
          "Price: \$${place["price"]}",
          style: const TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),

        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: Colors.white70,
        ),

        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => NewPage(
                title: place["name"]!,
                price: place["price"]!,
                image: place["img"]!,
              ),
            ),
          );
        },
      ),
    );
  }
}
