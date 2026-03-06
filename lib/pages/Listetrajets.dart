import 'package:flutter/material.dart';

class Listetrajets extends StatelessWidget {
  const Listetrajets({super.key});

  @override
  Widget build(BuildContext context) {
    final trips = <_TripItem>[
      _TripItem(//1
        departTime: "08:10",
        departCity: "Ville point de départ Béziers\n passager",
        duration: "2h15",
        arriveTime: "10:25",
        arriveCity: "Ville point d'arrivée Montpellier\n passager",
        price: "25,00 €",
        driverName: "Pierre Anane",
      ),
      _TripItem(//2
        departTime: "11:30",
        departCity: "Ville point de départ Béziers\n passager",
        duration: "1h40",
        arriveTime: "13:10",
        arriveCity: "Ville point d'arrivée Montpellier\n passager",
        price: "26,21 €",
        driverName: "Gile Bark",
      ),
      _TripItem(//3
        departTime: "16:05",
        departCity: "Ville point de départ Béziers\npassager",
        duration: "3h05",
        arriveTime: "19:10",
        arriveCity: "Ville point d'arrivée Montpellier\npassager",
        price: "30 €",
        driverName: "Ad Banne",
      ),
    ];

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
                  Navigator.pushReplacementNamed(context, '/Listetrajets');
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _TopBar(),

              Expanded(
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

                      Expanded(
                        child: ListView.separated(
                          itemCount: trips.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, i) {
                            return _TripCard(
                              trip: trips[i],
                              onConsult: () {
                                Navigator.pushNamed(
                                  context,
                                  '/DetailTrajet',
                                  arguments: trips[i],
                                );
                              },
                            );
                          },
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

/* ---------------------------
   TOP BAR
---------------------------- */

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
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset("Logo_LAS'CAR.png", fit: BoxFit.cover),
            ),
          ),
          const Spacer(),
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/Recherchetrajetconnecter');
            },
            child: const Row(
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
          const SizedBox(width: 12),
          Builder(
            builder: (context) => InkWell(
              onTap: () => Scaffold.of(context).openDrawer(),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 23, 255, 2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.person, color: Color(0xFF0B2D57)),
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.keyboard_arrow_down),
        ],
      ),
    );
  }
}

/* ---------------------------
   CARTE TRAJET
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFAEDDFF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.directions_car),
              ),
              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(trip.departCity),
                    Text(trip.arriveCity),
                  ],
                ),
              ),

              Text(trip.price),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Expanded(
                child: Text(trip.driverName),
              ),
              TextButton(
                onPressed: onConsult,
                child: const Text("Consulter"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/* ---------------------------
   MODEL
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