import 'package:flutter/material.dart';

import 'models/telephone.dart';
import 'pages/a_propos_page.dart';
import 'pages/telephone_detail_page.dart';

const _ink = Color(0xFF17233A);
const _blue = Color(0xFF246BFD);
const _background = Color(0xFFF6F8FC);

void _openAbout(BuildContext context) {
  Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const AProposPage()));
}

class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        title: const Text(
          'Accueil',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            onPressed: () => _openAbout(context),
            tooltip: 'À propos',
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.circle, color: _blue, size: 9),
                          SizedBox(width: 8),
                          Text(
                            'VOTRE BOUTIQUE MOBILE',
                            style: TextStyle(
                              color: _ink,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 52),
                  Container(
                    width: 184,
                    height: 184,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(42),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x1417233A),
                          blurRadius: 35,
                          offset: const Offset(0, 16),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(26),
                      child: Image.asset(
                        'Images/logo.jpg',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const DecoratedBox(
                            decoration: BoxDecoration(
                              color: Color(0xFFEEF3FF),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.phone_iphone_rounded,
                              color: _blue,
                              size: 76,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 42),
                  const Text(
                    'La technologie\nà portée de main.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _ink,
                      fontSize: 37,
                      height: 1.12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1.3,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Découvrez notre sélection de téléphones\net trouvez celui qui vous correspond.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF738096),
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 36),
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: FilledButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const CataloguePage(),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: _blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Voir le catalogue'),
                          SizedBox(width: 10),
                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_outlined,
                        color: Color(0xFF738096),
                        size: 16,
                      ),
                      SizedBox(width: 7),
                      Text(
                        'Des téléphones pour tous vos besoins',
                        style: TextStyle(
                          color: Color(0xFF738096),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CataloguePage extends StatelessWidget {
  const CataloguePage({super.key});

  static const _phones = [
    Telephone(
      name: 'Samsung Galaxy S22',
      brand: 'Samsung',
      price: '250 000 FCFA',
      memory: '128 Go',
      description:
          'Un smartphone compact et polyvalent pour vos photos, vos applications et vos activités du quotidien.',
      image: 'Images/images (1).jpg',
    ),
    Telephone(
      name: 'Samsung Galaxy S26',
      brand: 'Samsung',
      price: '850 000 FCFA',
      memory: '256 Go',
      description:
          'Un modèle récent au design soigné, conçu pour accompagner vos usages quotidiens.',
      image: 'Images/images (2).jpg',
    ),
    Telephone(
      name: 'Smartphone pliable LETSO',
      brand: 'LETSO',
      price: '200 000 FCFA',
      memory: '128 Go',
      description:
          'Un téléphone pliable au grand écran, pratique pour consulter vos contenus et rester connecté.',
      image: 'Images/images (3).jpg',
    ),
    Telephone(
      name: 'Samsung Galaxy Z Fold',
      brand: 'Samsung',
      price: '1 200 000 FCFA',
      memory: '512 Go',
      description:
          'Un smartphone pliable avec un grand écran adapté au multitâche et au divertissement.',
      image: 'Images/imm.jpg',
    ),
    Telephone(
      name: 'Samsung Galaxy S25 Ultra',
      brand: 'Samsung',
      price: '950 000 FCFA',
      memory: '512 Go',
      description:
          'Un modèle haut de gamme pensé pour la photo, la productivité et les usages exigeants.',
      image: 'Images/téléchargeme.jpg',
    ),
    Telephone(
      name: 'Samsung Galaxy A18',
      brand: 'Samsung',
      price: '150 000 FCFA',
      memory: '128 Go',
      description:
          'Un smartphone accessible pour communiquer, naviguer sur Internet et utiliser vos applications.',
      image: 'Images/téléchargement.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        title: const Text(
          'Catalogue',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            onPressed: () => _openAbout(context),
            tooltip: 'À propos',
            icon: const Icon(Icons.info_outline_rounded),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Trouvez votre prochain téléphone',
                  style: TextStyle(
                    color: _ink,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  '6 modèles · Prix indicatifs',
                  style: TextStyle(color: Color(0xFF738096), fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              itemCount: _phones.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return _TelephoneCard(phone: _phones[index]);
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Text(
              'Prix fictifs à confirmer auprès de la boutique.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF738096), fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class _TelephoneCard extends StatelessWidget {
  const _TelephoneCard({required this.phone});

  final Telephone phone;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0x0D17233A),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => TelephoneDetailPage(phone: phone),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: 76,
                height: 76,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9FAFC),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: SizedBox(
                      width: 60,
                      height: 66,
                      child: Hero(
                        tag: phone.image,
                        child: Image.asset(
                          phone.image,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(
                                Icons.phone_android_rounded,
                                color: _blue,
                                size: 40,
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      phone.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      phone.price,
                      style: const TextStyle(
                        color: _blue,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right_rounded, color: Color(0xFF738096)),
            ],
          ),
        ),
      ),
    );
  }
}
