//Flutter pages Espace membre

import 'package:flutter/material.dart'; // Les widgets Flutter (Scaffold, Text, Column, etc.)

class Espacemembre extends StatelessWidget {
  const Espacemembre ({super.key});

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
                child: Text(//menu changent connexion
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
                  Navigator.pushReplacementNamed(context, '/');//relier a l'accueil deco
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
            children: const [
              _TopBar(),
              Expanded(
                child: Center(
                  child: Text(
                    "⌛ Tableau de bord en cours de conception",//Prash du milieux
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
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
                    color: const Color.fromARGB(255, 0, 0, 0),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(Icons.person, color: Color.fromARGB(255, 0, 255, 47)),//logo utilisateur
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



