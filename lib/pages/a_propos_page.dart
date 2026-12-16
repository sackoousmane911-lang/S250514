import 'package:flutter/material.dart';

const _ink = Color(0xFF17233A);
const _blue = Color(0xFF246BFD);
const _background = Color(0xFFF6F8FC);

class AProposPage extends StatelessWidget {
  const AProposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        title: const Text(
          'À propos',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          Text(
            'Notre boutique',
            style: TextStyle(
              color: _ink,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Retrouvez-nous ou contactez-nous pour toute information sur nos téléphones.',
            style: TextStyle(
              color: Color(0xFF738096),
              fontSize: 15,
              height: 1.5,
            ),
          ),
          SizedBox(height: 24),
          _InfoCard(
            icon: Icons.location_on_outlined,
            title: 'Adresse',
            value: 'Moribabougou',
          ),
          SizedBox(height: 12),
          _InfoCard(
            icon: Icons.access_time_rounded,
            title: 'Horaires',
            value: '7 jours sur 7, de 8 h à 18 h',
          ),
          SizedBox(height: 12),
          _InfoCard(
            icon: Icons.phone_outlined,
            title: 'Téléphone',
            value: '79 90 23 09 · 76 26 54 37',
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _blue),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF738096),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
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
