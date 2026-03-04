import 'package:flutter/material.dart';
import 'pages/register_page.dart';//rejoin a l'autre page 
import 'pages/connexion.dart';//rejoin a l'autre page 
import 'pages/Accueil.dart';//rejoin à l'autre page 
import 'pages/Administrationduprofil.dart'; //rejoin à l'autre page 
import 'pages/Espacemembre.dart'; //rejoin à l'autre page css Recherchetrajet
import 'pages/Recherchetrajetconnecter.dart'; //rejoin à l'autre page 
import 'pages/Recherchetrajet.dart'; //rejoin à l'autre page
import 'pages/Listetrajets.dart'; //rejoin à l'autre page 
import 'pages/Reservationtrajet.dart'; //rejoin à l'autre page 
import 'pages/DetailTrajet.dart'; //rejoin à l'autre page  DetailTrajet
import 'pages/ConfirmationReservation.dart'; //rejoin à l'autre page ConfirmationReservation 
import 'pages/PlanningTrajets.dart'; //rejoin à l'autre page PlanningTrajets
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',//les routes
      routes: {
        '/inscription': (context) => const RegisterPage(),//rejoin a la page d'inscripion
        '/connexion': (context) => const connexion(),//premier page a s'ouvrire connexion
        '/': (context) => const Accueil(),//rejoin a la page de Accueil
        '/Administrationduprofil': (context) => const Administrationduprofil(),//rejoin a la page de Administrationduprofil
        '/Espacemembre': (context) => const Espacemembre(),//rejoin a la page de Espace
        '/Recherchetrajetconnecter': (context) => const Recherchetrajetconnecter(),//rejoin a la page de recherche connecter
        '/Recherchetrajet': (context) => const Recherchetrajet(),//rejoin a la page de recherche
        '/Listetrajets': (context) => const Listetrajets(),//rejoin a la page de recherche corriger
        '/Reservationtrajet': (context) => const Reservationtrajet(),//rejoin a la page de recherche a la liste reservationconnecter
        '/DetailTrajet': (context) => const DetailTrajet(),//rejoin a la page de DetailTrajet
        '/ConfirmationReservation': (context) => const ConfirmationReservation(),//rejoin a la page de ComfirmationReservation PlanningTrajets
        '/PlanningTrajets': (context) => const PlanningTrajets(),//rejoin a la page de PlanningTrajets
      },
    );
  }
}