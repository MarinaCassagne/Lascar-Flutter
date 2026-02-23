import 'package:flutter/material.dart';
import 'dart:convert'; // <-- nécessaire pour jsonEncode / jsonDecode
import 'package:http/http.dart' as http; // Package pour faire des requêtes HTTP (GET/POST...)

class Reservationtrajet extends StatefulWidget {
  const Reservationtrajet({super.key});

  @override
  State<Reservationtrajet> createState() => _ReservationConnecterState();
}

class _ReservationConnecterState extends State<Reservationtrajet> {
  // ------------------ Mock data (à remplacer par BDD/API)Aprés avoir terminer les vu flutter ------------------
  final String dateDepart = "Mardi 10 février 2026";
  final String heureDepart = "08:10";
  final String adresseDepart = "Adresse point de RDV passager";
  final String heureArrivee = "10:25";
  final String adresseArrivee = "Adresse point de dépose passager";
  final int nbPassagers = 1;

  final double prixTotalReservation = 42.50;
  final double soldeDispo = 15.00;

  bool utiliserSolde = true;

  @override
  Widget build(BuildContext context) {
    final double soldeUtilise = utiliserSolde
        ? (soldeDispo > prixTotalReservation ? prixTotalReservation : soldeDispo)
        : 0.0;

    final double montantTotal =
        (prixTotalReservation - soldeUtilise).clamp(0.0, double.infinity);

    return Scaffold(
      resizeToAvoidBottomInset: true,

      //DRAWER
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
                  Navigator.pushReplacementNamed(context, '');
                },
              ),
              ListTile(
                leading: const Icon(Icons.login),
                title: const Text("Planning de mes trajets"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, '');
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
                  Navigator.pushReplacementNamed(context, '/');
                },
              ),
            ],
          ),
        ),
      ),

      //bar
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

      // BODY: fond + SafeArea + TOPBAR + contenu "Réservation"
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
              const _TopBar(), // ta top bar

              // Contenu réservation
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Réservation",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF0B2D57),
                        ),
                      ),
                      const SizedBox(height: 12),

                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              _CardShell(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Récapitulatif de réservation",
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF0B2D57),
                                      ),
                                    ),
                                    const SizedBox(height: 10),

                                    _KeyValue(label: "Date de départ", value: dateDepart),
                                    const SizedBox(height: 8),

                                    _RowIconText(
                                      leftLabel: "Heure de départ",
                                      leftValue: heureDepart,
                                      rightText: adresseDepart,
                                    ),
                                    const SizedBox(height: 8),

                                    _RowIconText(
                                      leftLabel: "Heure d'arrivée",
                                      leftValue: heureArrivee,
                                      rightText: adresseArrivee,
                                    ),
                                    const SizedBox(height: 10),

                                    Row(
                                      children: [
                                        const Icon(Icons.people_alt_outlined,
                                            size: 18, color: Color(0xFF35506B)),
                                        const SizedBox(width: 8),
                                        Text(
                                          "$nbPassagers passager${nbPassagers > 1 ? "s" : ""}",
                                          style: const TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF35506B),
                                          ),
                                        ),
                                      ],
                                    ),

                                    const SizedBox(height: 12),
                                    const Divider(
                                      height: 1,
                                      thickness: 1,
                                      color: Color(0x110B2D57),
                                    ),
                                    const SizedBox(height: 10),

                                    Text(
                                      "Prix total de la réservation : ${_money(prixTotalReservation)}",
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF0B2D57),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 12),

                              _CardShell(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Solde",
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF0B2D57),
                                      ),
                                    ),
                                    const SizedBox(height: 8),

                                    InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () =>
                                          setState(() => utiliserSolde = !utiliserSolde),
                                      child: Row(
                                        children: [
                                          Checkbox(
                                            value: utiliserSolde,
                                            onChanged: (v) =>
                                                setState(() => utiliserSolde = v ?? false),
                                            activeColor: const Color(0xFF0B2D57),
                                          ),
                                          Expanded(
                                            child: Text(
                                              "Utilisez ${_money(soldeDispo)} de votre solde",
                                              style: const TextStyle(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFF0B2D57),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 12),

                              _CardShell(
                                child: Column(
                                  children: [
                                    _MiniLine(
                                      label: "Prix total de la réservation :",
                                      value: _money(prixTotalReservation),
                                      valueColor: const Color(0xFF0B2D57),
                                      bold: false,
                                    ),
                                    const SizedBox(height: 6),
                                    _MiniLine(
                                      label: "Solde :",
                                      value: "-${_money(soldeUtilise)}",
                                      valueColor: const Color(0xFF1E9E5A),
                                      bold: false,
                                    ),
                                    const SizedBox(height: 10),
                                    const Divider(
                                      height: 1,
                                      thickness: 1,
                                      color: Color(0x110B2D57),
                                    ),
                                    const SizedBox(height: 10),
                                    _MiniLine(
                                      label: "Montant total :",
                                      value: _money(montantTotal),
                                      valueColor: const Color(0xFF0B2D57),
                                      bold: true,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              Align(
                                alignment: Alignment.centerLeft,
                                child: SizedBox(
                                  height: 34,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      debugPrint(
                                          "Payer: total=$montantTotal, soldeUtilise=$soldeUtilise");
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
                                      "Payer",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),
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
}

// ===================================================================
// ✅ TA TOP BAR (copiée tel quelle)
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
              Navigator.pushNamed(context, '/Recherchetrajetconnecter');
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
                    color: const Color.fromARGB(255, 0, 0, 0),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.person,
                      color: Color.fromARGB(255, 0, 255, 47)),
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
// UI helpers (cards)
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

class _KeyValue extends StatelessWidget {
  final String label;
  final String value;

  const _KeyValue({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w900,
              color: Color(0xFF0B2D57),
            ),
          ),
        ),
        Expanded(
          flex: 7,
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: Color(0xFF35506B),
            ),
          ),
        ),
      ],
    );
  }
}

class _RowIconText extends StatelessWidget {
  final String leftLabel;
  final String leftValue;
  final String rightText;

  const _RowIconText({
    required this.leftLabel,
    required this.leftValue,
    required this.rightText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                leftLabel,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0B2D57),
                ),
              ),
              const SizedBox(height: 3),
              Text(
                leftValue,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0B2D57),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 7,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(Icons.arrow_forward, size: 16, color: Color(0xFF35506B)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  rightText,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF35506B),
                    height: 1.15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MiniLine extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  final bool bold;

  const _MiniLine({
    required this.label,
    required this.value,
    required this.valueColor,
    required this.bold,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: bold ? FontWeight.w900 : FontWeight.w800,
              color: const Color(0xFF0B2D57),
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 13 : 11.5,
            fontWeight: bold ? FontWeight.w900 : FontWeight.w800,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

String _money(double v) {
  final s = v.toStringAsFixed(2).replaceAll('.', ',');
  return "$s €";
}