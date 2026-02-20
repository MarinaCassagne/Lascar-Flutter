import 'package:flutter/material.dart';

class Listetrajets extends StatelessWidget {
  const Listetrajets ({super.key});

  @override
  Widget build(BuildContext context) {
    // Données mock (tu pourras remplacer par ta liste depuis la BDD/API)
    final trips = <_TripItem>[
      _TripItem(
        departTime: "08:10",
        departCity: "Ville point de départ\npassager",
        duration: "2h15",
        arriveTime: "10:25",
        arriveCity: "Ville point d'arrivée\npassager",
        price: "XXX,XX €",
        driverName: "Prénom du conducteur",
      ),
      _TripItem(
        departTime: "11:30",
        departCity: "Ville point de départ\npassager",
        duration: "1h40",
        arriveTime: "13:10",
        arriveCity: "Ville point d'arrivée\npassager",
        price: "XXX,XX €",
        driverName: "Prénom du conducteur",
      ),
      _TripItem(
        departTime: "16:05",
        departCity: "Ville point de départ\npassager",
        duration: "3h05",
        arriveTime: "19:10",
        arriveCity: "Ville point d'arrivée\npassager",
        price: "XXX,XX €",
        driverName: "Prénom du conducteur",
      ),
    ];

    return Container(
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
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Liste des trajets",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0B2D57),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Date de départ :  Mardi 10 février 2026",
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF35506B),
                ),
              ),
              const SizedBox(height: 12),

              // LISTE
              Expanded(
                child: ListView.separated(
                  itemCount: trips.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    return _TripCard(
                      trip: trips[i],
                      onConsult: () {
                        // Navigue où tu veux
                        // Navigator.pushNamed(context, '/detailTrajet', arguments: trips[i]);
                        debugPrint("Consulter trajet #$i");
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------------------
   UI: carte trajet (style image)
---------------------------- */

class _TripCard extends StatelessWidget {
  final _TripItem trip;
  final VoidCallback onConsult;

  const _TripCard({
    required this.trip,
    required this.onConsult,
  });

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
      child: Column(
        children: [
          // Ligne principale (horaires + villes + prix)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Petit “logo voiture”
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFAEDDFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.directions_car,
                  color: Color(0xFF0B2D57),
                ),
              ),
              const SizedBox(width: 12),

              // Bloc infos trajets
              Expanded(
                child: _TripLine(
                  departTime: trip.departTime,
                  departCity: trip.departCity,
                  duration: trip.duration,
                  arriveTime: trip.arriveTime,
                  arriveCity: trip.arriveCity,
                ),
              ),

              const SizedBox(width: 10),

              // Prix
              Text(
                trip.price,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0B2D57),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1, thickness: 1, color: Color(0x110B2D57)),
          const SizedBox(height: 10),

          // Bas de carte (conducteur + bouton consulter)
          Row(
            children: [
              Expanded(
                child: Text(
                  trip.driverName,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF35506B),
                  ),
                ),
              ),
              TextButton(
                onPressed: onConsult,
                style: TextButton.styleFrom(
                  foregroundColor: const Color(0xFF0B2D57),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      "Consulter",
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                    SizedBox(width: 8),
                    _CircleArrow(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TripLine extends StatelessWidget {
  final String departTime;
  final String departCity;
  final String duration;
  final String arriveTime;
  final String arriveCity;

  const _TripLine({
    required this.departTime,
    required this.departCity,
    required this.duration,
    required this.arriveTime,
    required this.arriveCity,
  });

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(
      fontSize: 11.5,
      fontWeight: FontWeight.w800,
      color: Color(0xFF0B2D57),
    );
    const subStyle = TextStyle(
      fontSize: 11.5,
      height: 1.15,
      fontWeight: FontWeight.w700,
      color: Color(0xFF35506B),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ligne du haut : départ -> durée -> arrivée
        Row(
          children: [
            _TimeBlock(
              time: departTime,
              label: "Heure départ",
              labelStyle: labelStyle,
            ),
            const SizedBox(width: 10),

            // Barre + durée au centre
            Expanded(
              child: Column(
                children: [
                  Row(
                    children: const [
                      _Dot(),
                      Expanded(child: _Line()),
                      _Dot(),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Durée du\ntrajet",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: Colors.grey.shade500,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 10),
            _TimeBlock(
              time: arriveTime,
              label: "Heure arrivée",
              labelStyle: labelStyle,
              alignEnd: true,
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Ligne du bas : villes départ / arrivée
        Row(
          children: [
            Expanded(
              child: Text(
                departCity,
                style: subStyle,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                arriveCity,
                textAlign: TextAlign.right,
                style: subStyle,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TimeBlock extends StatelessWidget {
  final String time;
  final String label;
  final TextStyle labelStyle;
  final bool alignEnd;

  const _TimeBlock({
    required this.time,
    required this.label,
    required this.labelStyle,
    this.alignEnd = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label, style: labelStyle),
        const SizedBox(height: 3),
        Text(
          time,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w900,
            color: Color(0xFF0B2D57),
          ),
        ),
      ],
    );
  }
}

class _CircleArrow extends StatelessWidget {
  const _CircleArrow();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: const Color(0xFF0B2D57),
        borderRadius: BorderRadius.circular(13),
      ),
      child: const Icon(Icons.chevron_right, color: Colors.white, size: 18),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: const Color(0xFF0B2D57),
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF0B2D57),
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}

/* ---------------------------
   Modèle simple
---------------------------- */

class _TripItem {
  final String departTime;
  final String departCity;
  final String duration;
  final String arriveTime;
  final String arriveCity;
  final String price;
  final String driverName;

  _TripItem({
    required this.departTime,
    required this.departCity,
    required this.duration,
    required this.arriveTime,
    required this.arriveCity,
    required this.price,
    required this.driverName,
  });
}
