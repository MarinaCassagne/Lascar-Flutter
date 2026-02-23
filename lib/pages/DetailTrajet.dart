import 'package:flutter/material.dart';

class DetailTrajet extends StatefulWidget {
  const DetailTrajet({super.key});

  @override
  State<DetailTrajet> createState() => _DetailTrajetState();
}

class _DetailTrajetState extends State<DetailTrajet> {
  // ------------------ Mock data (à remplacer par BDD/API) ------------------
  final String heureDepart = "08:10";
  final String heureArrivee = "10:25";

  final String villeDepartConducteur = "Ville de départ conducteur";

  final String villePointDepartPassager = "Ville point de départ passager";
  final String adresseDepart = "Adresse\npoint de RDV passager";

  final String villeEtapeConducteur = "Ville étape conducteur";

  final String villePointArriveePassager = "Ville point d'arrivée passager";
  final String adresseArrivee = "Adresse\npoint de dépose passager";

  final int placesDispo = 2;

  final String prenomConducteur = "Prénom de conducteur";
  final String modeleCouleur = "Modèle Couleur";

  final int nbPassagers = 1;
  final double prixTrajet = 42.50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(context),
      bottomNavigationBar: const _BottomBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFBFE6FF), Color(0xFFEAF6FF)],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _TopBar(),

              // Le contenu devient scrollable -> plus d'overflow
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Détails du trajet",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0B2D57),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Carte 1: Timeline trajet
                      _CardShell(
                        child: _TripTimeline(
                          heureDepart: heureDepart,
                          heureArrivee: heureArrivee,
                          villeDepartConducteur: villeDepartConducteur,
                          villePointDepartPassager: villePointDepartPassager,
                          adresseDepart: adresseDepart,
                          villeEtapeConducteur: villeEtapeConducteur,
                          villePointArriveePassager: villePointArriveePassager,
                          adresseArrivee: adresseArrivee,
                          placesDispo: placesDispo,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Carte 2: Conducteur
                      _CardShell(
                        child: Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF2F7FF),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: const Color(0x220B2D57)),
                              ),
                              child: const Icon(Icons.person, color: Color(0xFF0B2D57)),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    prenomConducteur,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF0B2D57),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      const Icon(Icons.directions_car,
                                          size: 16, color: Color(0xFF35506B)),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          modeleCouleur,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF35506B),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Carte 3: Passagers + Prix
                      _CardShell(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.people_alt_outlined,
                                    size: 18, color: Color(0xFF0B2D57)),
                                const SizedBox(width: 8),
                                Text(
                                  "Nombre de passagers : $nbPassagers",
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF0B2D57),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "Prix du trajet : ${_money(prixTrajet)}",
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF0B2D57),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Bouton dans le scroll (au lieu de Spacer qui overflow)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: SizedBox(
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () {
                              debugPrint("Réserver");
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0B2D57),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              "Réserver",
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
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
              title: const Text("Espace membre"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/Espacemembre');
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Proposer un trajet"),
              onTap: () {
                Navigator.pop(context);
                // ⚠️ Mets une vraie route ici (une fois finit toutes les vu)
                // Navigator.pushReplacementNamed(context, '/ProposerTrajet');
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Planning de mes trajets"),
              onTap: () {
                Navigator.pop(context);
                // Navigator.pushReplacementNamed(context, '/Planning');
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Mon solde"),
              onTap: () {
                Navigator.pop(context);
                // Navigator.pushReplacementNamed(context, '/Solde');
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Mon Profil"),
              onTap: () {
                Navigator.pop(context);
                // Navigator.pushReplacementNamed(context, '/Profil');
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Mes paramètres"),
              onTap: () {
                Navigator.pop(context);
                // Navigator.pushReplacementNamed(context, '/Parametres');
              },
            ),
            ListTile(
              leading: const Icon(Icons.login),
              title: const Text("Se déconnecter"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushReplacementNamed(context, '/');
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ===================================================================
// ✅ TOP BAR (style proche de la capture)
// ===================================================================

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
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("Logo_LAS'CAR.png", fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            "LAS'CAR",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: Color(0xFF0B2D57),
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () => Navigator.pushNamed(context, '/Recherchetrajetconnecter'),
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.search, color: Color(0xFF0B2D57)),
                  SizedBox(width: 6),
                  Text(
                    "Rechercher",
                    style: TextStyle(
                      color: Color(0xFF0B2D57),
                      fontWeight: FontWeight.w700,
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
                    color: const Color(0xFF0B2D57),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.person, color: Colors.white),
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

// ===================================================================
// Bottom bar (réseaux + ©)
// ===================================================================

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              InkWell(
                onTap: () => debugPrint("Instagram"),
                child: Image.asset("Instagram.png", width: 40, height: 40),
              ),
              const SizedBox(width: 16),
              InkWell(
                onTap: () => debugPrint("Facebook"),
                child: Image.asset("Facebook.png", width: 40, height: 40),
              ),
              const SizedBox(width: 16),
              InkWell(
                onTap: () => debugPrint("Twitter"),
                child: Image.asset("Twitter.png", width: 40, height: 40),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
              foregroundColor: const Color(0xFF0B2D57),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            child: const Text("© 2025 LAS'CAR"),
          ),
        ],
      ),
    );
  }
}

// ===================================================================
// Cards
// ===================================================================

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
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0x220B2D57)),
        boxShadow: const [
          BoxShadow(
            blurRadius: 12,
            offset: Offset(0, 6),
            color: Color(0x14000000),
          ),
        ],
      ),
      child: child,
    );
  }
}

// ===================================================================
// Timeline "Détails du trajet"
// ===================================================================

class _TripTimeline extends StatelessWidget {
  final String heureDepart;
  final String heureArrivee;

  final String villeDepartConducteur;

  final String villePointDepartPassager;
  final String adresseDepart;

  final String villeEtapeConducteur;

  final String villePointArriveePassager;
  final String adresseArrivee;

  final int placesDispo;

  const _TripTimeline({
    required this.heureDepart,
    required this.heureArrivee,
    required this.villeDepartConducteur,
    required this.villePointDepartPassager,
    required this.adresseDepart,
    required this.villeEtapeConducteur,
    required this.villePointArriveePassager,
    required this.adresseArrivee,
    required this.placesDispo,
  });

  @override
  Widget build(BuildContext context) {
    const titleStyle = TextStyle(
      fontSize: 12.5,
      fontWeight: FontWeight.w900,
      color: Color(0xFF0B2D57),
    );

    const subStyle = TextStyle(
      fontSize: 11.5,
      fontWeight: FontWeight.w800,
      color: Color(0xFF35506B),
      height: 1.2,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 72,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Heure de\n départ", style: subStyle),
                  const SizedBox(height: 6),
                  Text(heureDepart, style: titleStyle),
                  const SizedBox(height: 46),
                  const Text("Heure\n d'arrivée", style: subStyle),
                  const SizedBox(height: 6),
                  Text(heureArrivee, style: titleStyle),
                ],
              ),
            ),
            SizedBox(
              width: 22,
              height: 160, // important pour que Positioned ait une base claire
              child: Stack(
                children: const [
                  Positioned.fill(
                    left: 10,
                    child: SizedBox(width: 2, child: ColoredBox(color: Color(0xFF0B2D57))),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Stack(
                children: [
                  // Ligne + points ensemble dans un Stack commun plus simple
                  Positioned(
                    left: -32,
                    top: 0,
                    bottom: 0,
                    child: SizedBox(
                      width: 22,
                      child: Stack(
                        children: const [
                          Positioned.fill(
                            left: 10,
                            child: SizedBox(width: 2, child: ColoredBox(color: Color(0xFF0B2D57))),
                          ),
                          _Dot(y: 0),
                          _Dot(y: 44),
                          _Dot(y: 92),
                          _Dot(y: 140),
                        ],
                      ),
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(villeDepartConducteur, style: titleStyle),
                      const SizedBox(height: 18),
                      Text(villePointDepartPassager, style: titleStyle),
                      const SizedBox(height: 2),
                      Text(adresseDepart, style: subStyle),
                      const SizedBox(height: 18),
                      Text(villeEtapeConducteur, style: titleStyle),
                      const SizedBox(height: 18),
                      Text(villePointArriveePassager, style: titleStyle),
                      const SizedBox(height: 2),
                      Text(adresseArrivee, style: subStyle),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.event_seat_outlined, size: 18, color: Color(0xFF0B2D57)),
            const SizedBox(width: 8),
            Text(
              "Nombre de places disponibles : $placesDispo",
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Color(0xFF0B2D57),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  final double y;
  const _Dot({required this.y});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: y,
      left: 3,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF0B2D57), width: 2),
        ),
        child: const SizedBox(width: 14, height: 14),
      ),
    );
  }
}

String _money(double v) {
  final s = v.toStringAsFixed(2).replaceAll('.', ',');
  return "$s €";
}