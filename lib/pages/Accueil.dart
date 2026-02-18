import 'package:flutter/material.dart';

class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      // on ne touche pas à ton Drawer
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: Color(0xFFAEDDFF)),
                child: Text(
                  "Menu",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0B2D57),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person_add),
                title: const Text("S'inscrire"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/inscription');
                },
              ),
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Se connecter"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/connexion');
                },
              ),
            ],
          ),
        ),
      ),

      // on ne touche pas à ton footer/bottomNavigationBar
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () => print("Instagram"),
                  child: Image.asset("Instagram.png", width: 40, height: 40),
                ),
                const SizedBox(width: 16),
                InkWell(
                  onTap: () => print("Facebook"),
                  child: Image.asset("Facebook.png", width: 40, height: 40),
                ),
                const SizedBox(width: 16),
                InkWell(
                  onTap: () => print("Twitter"),
                  child: Image.asset("Twitter.png", width: 40, height: 40),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade300,
                foregroundColor: const Color(0xFF0B2D57),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              child: const Text("© 2025 LASCAR"),
            ),
          ],
        ),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFBFE6FF),
              Color(0xFFEAF6FF),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: const [
              _TopBar(),
              Expanded(
                // ICI : on remplace le Center(...) par le contenu style “image”
                child: _AccueilBody(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//  top bar inchangée
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        color: Color(0xFFAEDDFF),
        boxShadow: [
          BoxShadow(
            blurRadius: 14,
            offset: Offset(0, 4),
            color: Color(0x22000000),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                "Logo_LAS'CAR.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Recherche cliquée")),
              );
            },
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.search, color: Color(0xFF0B2D57)),
                  SizedBox(width: 6),
                  Text(
                    "Recherche",
                    style: TextStyle(
                      color: Color(0xFF0B2D57),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Builder(
            builder: (context) => Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => Scaffold.of(context).openDrawer(),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE8B5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.person, color: Color(0xFF0B2D57)),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.keyboard_arrow_down, color: Color(0xFF0B2D57)),
        ],
      ),
    );
  }
}

class _AccueilBody extends StatelessWidget {
  const _AccueilBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _HeroBanner(),
          const SizedBox(height: 14),

          const _SectionTitle("Les actualités"),
          const SizedBox(height: 10),

          _CardShell(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // logo petit à gauche (comme sur l’image)
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    "Logo_LAS'CAR.png",
                    width: 54,
                    height: 54,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: const Color(0xFFAEDDFF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.directions_car, color: Color(0xFF0B2D57)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "À propos",
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF0B2D57),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "LASCAR est une application de transport fondée sur une communauté.\n"
                        "Elle permet à chaque année à x0 de membres actifs de partager un trajet en France.\n"
                        "La plateforme met en relation des conducteurs ayant des places libres avec des passagers\n"
                        "se rendant dans la même direction, afin qu'ils puissent partager les frais du trajet.",
                        style: TextStyle(
                          height: 1.25,
                          fontSize: 12.5,
                          color: Color(0xFF35506B),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const _SectionTitle("Derniers avis"),
const SizedBox(height: 10),

_CardShell(//block Avis
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: const [
      Text(
        "Elle permet à chaque année à x0 de membres actifs de partager un trajet en France.\n"
        "Je la note : 10/10",
        style: TextStyle(
          height: 1.3,
          fontSize: 12.5,
          color: Color(0xFF35506B),
          fontWeight: FontWeight.w600,
        ),
      ),
      SizedBox(height: 12),
      Text(
        "La plateforme met en relation des conducteurs ayant des places libres avec des passagers.\n"
        "Je la note : 10/10",
        style: TextStyle(
          height: 1.3,
          fontSize: 12.5,
          color: Color(0xFF35506B),
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  ),
),//fin du block Avis

          const SizedBox(height: 12),
          const _SectionTitle("Taux d'activités"),//titre du block activités

          //Début du block activités
          _CardShell(
  child: SizedBox(
    height: 120,
    width: double.infinity,
    child: ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        "graphique.png",
        fit: BoxFit.contain, // ou BoxFit.cover si tu veux qu'elle remplisse
        errorBuilder: (_, __, ___) => const Center(
          child: Icon(
            Icons.show_chart,
            size: 40,
            color: Color(0xFF0B2D57),
          ),
        ),
      ),
    ),
  ),
),//fin du block activités


          const SizedBox(height: 12),
          const _SectionTitle("Nouveau trajet"),
          const SizedBox(height: 10),

          _CardShell(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Offre",
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0B2D57),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Ajout d'un nouveau trajet (offre / demande)",
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.2,
                    color: Color(0xFF35506B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  "Demande",
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0B2D57),
                  ),
                ),
                const SizedBox(height: 22),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220, // plus grand qu'avant
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFAEDDFF),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            blurRadius: 14,
            offset: Offset(0, 6),
            color: Color(0x22000000),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            //  IMAGE PLUS GRANDE
            Image.asset(
              "Voiture.png",
              fit: BoxFit.cover,
            ),

            //  léger overlay pour que le texte soit lisible
            Container(
              color: Colors.black.withOpacity(0.25),
            ),

            //  TEXTE CENTRÉ AU MILIEU DE L’IMAGE
            const Center(
              child: Text(
                "Las’Car - Plateforme de covoiturage",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

























class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w900,
        color: Color(0xFF0B2D57),
      ),
    );
  }
}

class _EmptyCard extends StatelessWidget {
  final double height;
  const _EmptyCard({required this.height});

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      child: SizedBox(height: height),
    );
  }
}

class _CardShell extends StatelessWidget {
  final Widget child;
  const _CardShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x220B2D57)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 14,
            offset: Offset(0, 6),
            color: Color(0x14000000),
          ),
        ],
      ),
      child: child,
    );
  }
}
