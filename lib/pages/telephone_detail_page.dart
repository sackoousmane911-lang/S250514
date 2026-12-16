import 'package:flutter/material.dart';

import '../models/telephone.dart';
import 'a_propos_page.dart';

const _ink = Color(0xFF17233A);
const _blue = Color(0xFF246BFD);
const _background = Color(0xFFF6F8FC);

class TelephoneDetailPage extends StatelessWidget {
  const TelephoneDetailPage({super.key, required this.phone});

  final Telephone phone;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        title: Text(phone.name),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const AProposPage(),
                ),
              );
            },
            tooltip: 'À propos',
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 280,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Hero(
                tag: phone.image,
                child: Image.asset(
                  phone.image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.phone_android_rounded,
                    color: _blue,
                    size: 80,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              phone.brand.toUpperCase(),
              style: const TextStyle(
                color: _blue,
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              phone.name,
              style: const TextStyle(
                color: _ink,
                fontSize: 26,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              phone.price,
              style: const TextStyle(
                color: _blue,
                fontSize: 22,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(Icons.storage_rounded, color: _blue),
                  const SizedBox(width: 12),
                  const Text(
                    'Mémoire',
                    style: TextStyle(
                      color: _ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    phone.memory,
                    style: const TextStyle(
                      color: _ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Description',
              style: TextStyle(
                color: _ink,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              phone.description,
              style: const TextStyle(
                color: Color(0xFF738096),
                fontSize: 15,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Prix et caractéristiques indicatifs, à confirmer auprès de la boutique.',
              style: TextStyle(
                color: Color(0xFF738096),
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
