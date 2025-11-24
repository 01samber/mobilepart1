import 'package:flutter/material.dart';

class NewPage extends StatefulWidget {
  final String title;
  final String price;
  final String image;

  const NewPage({
    super.key,
    required this.title,
    required this.price,
    required this.image,
  });

  @override
  State<NewPage> createState() => _NewPageState();
}

class _NewPageState extends State<NewPage> {
  int nightCount = 1;
  int travelerCount = 1;

  String hotelChoice = "Standard Hotel";
  String roomChoice = "Standard Room";

  bool breakfast = false;
  bool seaView = false;

  final List<String> hotelOptions = [
    "Standard Hotel",
    "Luxury Resort",
    "Boutique Stay",
    "Budget Inn"
  ];

  final List<String> roomOptions = [
    "Standard Room",
    "Deluxe Room",
    "Suite",
    "Family Room"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            widget.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A4BAF),
              Color(0xFFB86AD9),
              Color(0xFFF59CC3),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 110, 24, 30),
          child: Column(
            children: [
              _headerImage(),
              const SizedBox(height: 25),

              _infoCard(
                child: Text(
                  "\$${widget.price} / night",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              _infoCard(
                child: _counter(
                  title: "Nights",
                  count: nightCount,
                  onMinus: () {
                    if (nightCount > 1) setState(() => nightCount--);
                  },
                  onPlus: () => setState(() => nightCount++),
                ),
              ),
              const SizedBox(height: 20),

              _infoCard(
                child: _counter(
                  title: "Travelers",
                  count: travelerCount,
                  onMinus: () {
                    if (travelerCount > 1) setState(() => travelerCount--);
                  },
                  onPlus: () => setState(() => travelerCount++),
                ),
              ),
              const SizedBox(height: 20),

              _infoCard(
                child: _dropdown(
                  title: "Hotel",
                  value: hotelChoice,
                  items: hotelOptions,
                  onChanged: (v) => setState(() => hotelChoice = v!),
                ),
              ),
              const SizedBox(height: 20),

              _infoCard(
                child: _dropdown(
                  title: "Room Type",
                  value: roomChoice,
                  items: roomOptions,
                  onChanged: (v) => setState(() => roomChoice = v!),
                ),
              ),
              const SizedBox(height: 20),

              _infoCard(
                child: _toggle(
                  label: "Breakfast Included",
                  value: breakfast,
                  onChanged: (v) => setState(() => breakfast = v),
                  activeColor: Colors.pinkAccent,
                ),
              ),
              const SizedBox(height: 20),

              _infoCard(
                child: _toggle(
                  label: "Ocean View",
                  value: seaView,
                  onChanged: (v) => setState(() => seaView = v),
                  activeColor: Colors.lightBlueAccent,
                ),
              ),
              const SizedBox(height: 40),

              _bookButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: Image.asset(
        widget.image,
        width: double.infinity,
        height: 220,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _infoCard({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(1, 3),
            color: Colors.black.withOpacity(0.18),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _counter({
    required String title,
    required int count,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.remove_circle_outline),
              color: Colors.redAccent,
              onPressed: onMinus,
            ),
            Text(
              "$count",
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add_circle_outline),
              color: Colors.greenAccent,
              onPressed: onPlus,
            ),
          ],
        ),
      ],
    );
  }

  Widget _dropdown({
    required String title,
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButton<String>(
          isExpanded: true,
          value: value,
          dropdownColor: Colors.deepPurple.shade700,
          underline: const SizedBox(),
          items: items.map((e) {
            return DropdownMenuItem(
              value: e,
              child: Text(e, style: const TextStyle(color: Colors.white)),
            );
          }).toList(),
          onChanged: onChanged,
          iconEnabledColor: Colors.white,
        ),
      ],
    );
  }

  Widget _toggle({
    required String label,
    required bool value,
    required Function(bool) onChanged,
    required Color activeColor,
  }) {
    return SwitchListTile(
      title: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
      value: value,
      activeColor: activeColor,
      onChanged: onChanged,
    );
  }

  Widget _bookButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pinkAccent,
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 12,
      ),
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.pinkAccent,
            content: Text(
              "Booked $nightCount night(s) at $hotelChoice in a $roomChoice "
              "for $travelerCount traveler(s)"
              "${breakfast ? " + breakfast" : ""}"
              "${seaView ? " + ocean view" : ""} 🌍✨",
            ),
          ),
        );
      },
      child: const Text(
        "Book Now",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
