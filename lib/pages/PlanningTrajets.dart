import 'package:flutter/material.dart';

/// Écran "Planning de mes trajets" (comme sur l'image figma)
class PlanningTrajets extends StatelessWidget {
  const PlanningTrajets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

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
                title: const Text("Espace membre"),//A faire
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/Espacemembre');//redirection OK
                },
              ),
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Proposer un trajet"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '');
                },
              ),
                ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Planning de mes trajets"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/planningTrajets');
                },
              ),
                  ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Mon solde"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '');
                },
              ),
                      ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Mon Profil"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '');
                },
              ),
                      ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Mes paramètres"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '');
                },
              ),
                   ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Se déconnecter"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '/');//relier a l'accueil deco
                },
              ),
            ],
          ),
        ),
      ),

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
            children: const [
              _TopBar(), // même style que ton écran
              Expanded(child: _PlanningBody()),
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
                    color: const Color.fromARGB(255, 38, 255, 0),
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

class _PlanningBody extends StatelessWidget {
  const _PlanningBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 26, right: 26, top: 26, bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre + onglets "Mes trajets / Mes réservations" (comme l'image)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Expanded(
                  child: Text(
                    "Planning de mes trajets",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0B2D57),
                    ),
                  ),
                ),
                _TopTabs(),
              ],
            ),
            const SizedBox(height: 18),

            /*// SECTION: Mes trajets / Conducteur
            const _SectionLabel(title: "Mes trajets"),
            const SizedBox(height: 10),
            const _SubSectionLabel(title: "Conducteur"),
            const SizedBox(height: 12),

            _TripCard(
              dateLabel: "Date de départ",
              departHour: "Heure de départ",
              departAddress: "Adresse point de RDV passager",
              arriveHour: "Heure d'arrivée",
              arriveAddress: "Adresse point de dépose passager",
              passengersText: "X passagers",
              onConsult: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Consulter (trajet conducteur)")),
                );
              },
              onDelete: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Supprimer (trajet conducteur)")),
                );
              },
            ),
            const SizedBox(height: 16),
            _TripCard(
              dateLabel: "Date de départ",
              departHour: "Heure de départ",
              departAddress: "Adresse point de RDV passager",
              arriveHour: "Heure d'arrivée",
              arriveAddress: "Adresse point de dépose passager",
              passengersText: "X passagers",
              onConsult: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Consulter (trajet conducteur)")),
                );
              },
              onDelete: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Supprimer (trajet conducteur)")),
                );
              },
            ),*/

            const SizedBox(height: 24),

            // SECTION: Mes réservations / Passager
            const _SectionLabel(title: "Mes réservations"),
            const SizedBox(height: 10),
            const _SubSectionLabel(title: "Passager"),
            const SizedBox(height: 12),

            _TripCard(
              dateLabel: "08/03/2026",
              departHour: "Heure de départ : 8h10",
              departAddress: "Adresse point de RDV passager : Béziers",
              arriveHour: "Heure d'arrivée : 10:25",
              arriveAddress: "Adresse point de dépose passager : Montpellier ",
              passengersText: "1 passagers",
              onConsult: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Consulter (réservation)")),
                );
              },
              onDelete: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Supprimer (réservation)")),
                );
              },
            ),
            /*const SizedBox(height: 16),
            _TripCard(
              dateLabel: "Date de départ",
              departHour: "Heure de départ",
              departAddress: "Adresse point de RDV passager",
              arriveHour: "Heure d'arrivée",
              arriveAddress: "Adresse point de dépose passager",
              passengersText: "X passagers",
              onConsult: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Consulter (réservation)")),
                );
              },
              onDelete: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Supprimer (réservation)")),
                );
              },
            ),*/
          ],
        ),
      ),
    );
  }
}

/// Onglets en haut à droite (Mes trajets / Mes réservations)
class _TopTabs extends StatelessWidget {
  const _TopTabs();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _TabText(
          text: "Mes trajets",
          isSelected: true,
          onTap: () {},
        ),
        const SizedBox(width: 16),
        _TabText(
          text: "Mes réservations",
          isSelected: false,
          onTap: () {},
        ),
      ],
    );
  }
}

class _TabText extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabText({
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Text(
          text,
          style: TextStyle(
            color: const Color(0xFF0B2D57),
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            decoration: isSelected ? TextDecoration.underline : TextDecoration.none,
          ),
        ),
      ),
    );
  }
}

/// Carte trajet / réservation (style proche screenshot)
class _TripCard extends StatelessWidget {
  final String dateLabel;
  final String departHour;
  final String departAddress;
  final String arriveHour;
  final String arriveAddress;
  final String passengersText;
  final VoidCallback onConsult;
  final VoidCallback onDelete;

  const _TripCard({
    required this.dateLabel,
    required this.departHour,
    required this.departAddress,
    required this.arriveHour,
    required this.arriveAddress,
    required this.passengersText,
    required this.onConsult,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            blurRadius: 14,
            offset: Offset(0, 6),
            color: Color(0x14000000),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bloc gauche : infos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateLabel,
                  style: const TextStyle(
                    color: Color(0xFF0B2D57),
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),

                _InfoLine(
                  left: departHour,
                  right: departAddress,
                  showArrow: true,
                ),
                const SizedBox(height: 8),
                _InfoLine(
                  left: arriveHour,
                  right: arriveAddress,
                  showArrow: true,
                ),
                const SizedBox(height: 14),

                Row(
                  children: [
                    const Icon(Icons.person_off_outlined,
                        size: 18, color: Color(0xFF0B2D57)),
                    const SizedBox(width: 8),
                    Text(
                      passengersText,
                      style: const TextStyle(
                        color: Color(0xFF0B2D57),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bloc droit : actions (Consulter / Supprimer)
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _ActionRow(
                label: "Consulter",
                icon: Icons.arrow_forward,
                circle: true,
                onTap: onConsult,
              ),
              const SizedBox(height: 12),
              _ActionRow(
                label: "Supprimer",
                icon: Icons.delete_outline,
                circle: false,
                onTap: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  final String left;
  final String right;
  final bool showArrow;

  const _InfoLine({
    required this.left,
    required this.right,
    this.showArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 110,
          child: Text(
            left,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        if (showArrow) ...[
          const SizedBox(width: 8),
          Icon(Icons.arrow_right_alt, size: 18, color: Colors.grey.shade600),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: Text(
            right,
            style: TextStyle(
              color: Colors.grey.shade700,
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool circle;
  final VoidCallback onTap;

  const _ActionRow({
    required this.label,
    required this.icon,
    required this.circle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = const Color(0xFF0B2D57);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF0B2D57),
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
          const SizedBox(width: 10),
          if (circle)
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 1.4),
                color: Colors.white,
              ),
              child: Icon(icon, size: 16, color: color),
            )
          else
            Icon(icon, size: 22, color: color),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String title;
  const _SectionLabel({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w800,
        color: Color(0xFF0B2D57),
      ),
    );
  }
}

class _SubSectionLabel extends StatelessWidget {
  final String title;
  const _SubSectionLabel({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w800,
        color: Color(0xFF0B2D57),
      ),
    );
  }
}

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
              backgroundColor: Colors.grey.shade300,
              foregroundColor: const Color(0xFF0B2D57),
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            child: const Text("© 2025 LASCAR"),
          ),
        ],
      ),
    );
  }
}