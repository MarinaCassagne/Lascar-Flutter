import 'package:flutter/material.dart';

class ConfirmationReservation extends StatelessWidget {
  const ConfirmationReservation({super.key});

  @override
  Widget build(BuildContext context) {
    const blueTop = Color(0xFFAEDDFF);
    const blueDark = Color(0xFF0B2D57);

    return Scaffold(
      resizeToAvoidBottomInset: true,

      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: blueTop),
                child: Text(
                  "Menu",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: blueDark,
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
                leading: const Icon(Icons.directions_car),
                title: const Text("Proposer un trajet"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO route
                },
              ),
              ListTile(
                leading: const Icon(Icons.calendar_month),
                title: const Text("Planning de mes trajets"),
                onTap: () {
               Navigator.pushNamed(context, '/PlanningTrajets'); //redirection PlanningTrajets
                  // TODO route
                },
              ),
              ListTile(
                leading: const Icon(Icons.account_balance_wallet),
                title: const Text("Mon solde"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO route
                },
              ),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Mon Profil"),
                onTap: () {
                  Navigator.pop(context);
                   Navigator.pushNamed(context, '/PlanningTrajets'); //redirection PlanningTrajets
                  // TODO route
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings),
                title: const Text("Mes paramètres"),
                onTap: () {
                  Navigator.pop(context);
                  // TODO route
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text("Se déconnecter"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/');
                },
              ),
            ],
          ),
        ),
      ),

      // Footer qui ressemble à l'image : bande bleue + icônes + © à droite
      bottomNavigationBar: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          color: Color(0xFFBFE6FF),
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              offset: Offset(0, -2),
              color: Color(0x14000000),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () => debugPrint("Instagram"),
                  child: Image.asset("Instagram.png", width: 22, height: 22),
                ),
                const SizedBox(width: 14),
                InkWell(
                  onTap: () => debugPrint("Facebook"),
                  child: Image.asset("Facebook.png", width: 22, height: 22),
                ),
                const SizedBox(width: 14),
                InkWell(
                  onTap: () => debugPrint("Twitter"),
                  child: Image.asset("Twitter.png", width: 22, height: 22),
                ),
              ],
            ),
            const Text(
              "©2025 LASCAR",
              style: TextStyle(
                color: blueDark,
                fontWeight: FontWeight.w600,
              ),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _TopBar(),

              // Titre comme sur l’image (aligné à gauche)
              const Padding(
                padding: EdgeInsets.fromLTRB(18, 18, 18, 10),
                child: Text(
                  "Confirmation de réservation",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: blueDark,
                  ),
                ),
              ),

              // Carte de confirmation
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.92),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: const Color(0x220B2D57)),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 14,
                        offset: Offset(0, 6),
                        color: Color(0x12000000),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.check_box, color: Color.fromARGB(255, 0, 255, 106)),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                "Félicitations ! Réservation validée.",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0B2D57),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Réservation n°X2358",
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF0B2D57),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Vous allez recevoir une confirmation par mail.",
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Color(0xFF0B2D57),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    const blueTop = Color(0xFFAEDDFF);
    const blueDark = Color(0xFF0B2D57);

    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: const BoxDecoration(
        color: blueTop,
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
          // Logo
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

          // Rechercher (comme sur l'image : icône + "Rechercher")
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/Recherchetrajetconnecter');
            },
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.search, color: blueDark),
                  SizedBox(width: 6),
                  Text(
                    "Rechercher",
                    style: TextStyle(
                      color: blueDark,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Avatar utilisateur (rond vert) + flèche
          Builder(
            builder: (context) => InkWell(
              onTap: () => Scaffold.of(context).openDrawer(),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 0, 255, 149), // vert
                  borderRadius: BorderRadius.circular(19),
                ),
                child: const Icon(Icons.person, color: Color.fromARGB(255, 0, 0, 0)),//logo user
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.keyboard_arrow_down, color: blueDark),
        ],
      ),
    );
  }
}