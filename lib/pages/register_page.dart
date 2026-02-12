import 'dart:convert'; // Permet de convertir des objets Dart en JSON (et inversement)
import 'package:http/http.dart' as http; // Package pour faire des requêtes HTTP (GET/POST...) vers une API
import 'package:flutter/material.dart'; // Les widgets Flutter (Scaffold, Text, Column, etc.)

// Page d'inscription principale
class RegisterPage extends StatelessWidget { // Une page "statique" (pas d'état interne) -> StatelessWidget
  const RegisterPage({super.key}); // Constructeur + key (utile pour Flutter)

  @override // On remplace la méthode build() du parent
  Widget build(BuildContext context) { // build() décrit l'interface à afficher
    return Scaffold( // Scaffold = page standard Flutter (header, body, drawer, footer, etc.)
      resizeToAvoidBottomInset: true, // Évite que le clavier cache les champs (ajuste la page)

      // ICI on ajoute le Drawer --> pour un menu burger
      drawer: Drawer( // Drawer = menu qui glisse depuis la gauche
        child: SafeArea( // Évite d'être sous la barre du téléphone (notch)
          child: ListView( // Liste verticale scrollable
            padding: EdgeInsets.zero, // Enlève le padding automatique
            children: const [ // Children de la ListView (const = widgets immuables optimisés)
              DrawerHeader( // En-tête du menu
                decoration: BoxDecoration( // Décoration de la zone
                  color: Color(0xFFAEDDFF), // Couleur de fond du header
                ),
                child: Text( // Texte affiché dans le header
                  "Menu",
                  style: TextStyle( // Style du texte
                    fontSize: 22, // Taille
                    fontWeight: FontWeight.w800, // Gras
                    color: Color(0xFF0B2D57), // Couleur du texte
                  ),
                ),
              ),
              ListTile( // Une ligne cliquable du menu
                leading: Icon(Icons.person), // Icône à gauche
                title: Text("Sincrire"), // Texte affiché
              ),
              ListTile( // Deuxième choix du menu
                leading: Icon(Icons.settings), // Icône à gauche
                title: Text("Se connecter"), // Texte affiché
              ),
            ],
          ),
        ),
      ),
      // fin du Drawer

      // FOOTER ICI (et pas dans le Column)
      bottomNavigationBar: Padding( // Zone en bas de l'écran
        padding: const EdgeInsets.all(12), // Marge intérieure autour du footer
        child: Row( // Met les éléments sur une ligne
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // Met un élément à gauche et un à droite
          children: [
            // Logos réseaux isolés
            Row( // Sous-ligne pour les logos
              children: [
                InkWell( // InkWell = widget qui détecte le tap (clic)
                  onTap: () { // Quand on clique
                    // ignore: avoid_print
                    print("Instagram"); // Écrit dans la console (debug)
                  },
                  child: Image.asset("Instagram.png", width: 40, height: 40), // Image depuis assets
                ),
                const SizedBox(width: 16), // Espace entre les logos
                InkWell(
                  onTap: () {
                    // ignore: avoid_print
                    print("Facebook");
                  },
                  child: Image.asset("Facebook.png", width: 40, height: 40),
                ),
                const SizedBox(width: 16),
                InkWell(
                  onTap: () {
                    // ignore: avoid_print
                    print("Twitter");
                  },
                  child: Image.asset("Twitter.png", width: 40, height: 40),
                ),
              ],
            ),

            ElevatedButton( // Bouton à droite du footer
              onPressed: () {}, // Action quand on clique (vide ici)
              style: ElevatedButton.styleFrom( // Style du bouton
                backgroundColor: Colors.grey.shade300, // Couleur de fond
                foregroundColor: const Color(0xFF0B2D57), // Couleur du texte/icône
                elevation: 0, // Pas d’ombre
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), // Taille intérieure
              ),
              child: const Text("c 2025 LASCAR"), // Texte du bouton
            ),
          ],
        ),
      ),
      // fin du footer

      //Début du corps
      body: Container( // Container = boîte qui peut gérer taille, déco, couleur, etc.
        width: double.infinity, // Prend toute la largeur
        height: double.infinity, // Prend toute la hauteur
        decoration: const BoxDecoration( // Décoration du fond
          gradient: LinearGradient( // Dégradé de couleurs
            begin: Alignment.topCenter, // Départ en haut
            end: Alignment.bottomCenter, // Arrive en bas
            colors: [
              Color(0xFFBFE6FF), // Couleur du haut
              Color(0xFFEAF6FF), // Couleur du bas
            ],
          ),
        ),

        //début des grids
        child: SafeArea( // Évite les zones système (notch etc.)
          child: Column( // Organisation verticale
            children: [
              const _TopBar(), // Barre du haut (widget séparé)
              Expanded( // Prend tout l'espace restant sous la barre du haut
                child: Center( // Centre le contenu
                  child: SingleChildScrollView( // Permet de scroller si l'écran est petit
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20, // Marges gauche/droite
                      vertical: 24, // Marges haut/bas
                    ),
                    child: ConstrainedBox( // Limite la largeur max
                      constraints: const BoxConstraints(maxWidth: 1050), // Largeur maxi (web/tablette)
                      child: LayoutBuilder( // Donne la taille dispo (pour responsive)
                        builder: (context, c) { // c = contraintes disponibles
                          final isWide = c.maxWidth >= 900; // Si largeur >= 900 => mode grand écran
                          final left = const _IllustrationCard(); // Carte image (à gauche)
                          final right = const _RegisterFormCard(); // Carte formulaire (à droite)

                          return isWide
                              ? Row( // Si écran large => côte à côte
                                  crossAxisAlignment: CrossAxisAlignment.start, // Alignement en haut
                                  children: [
                                    Expanded(flex: 5, child: left), // Colonne gauche (plus large)
                                    const SizedBox(width: 40), // Espace entre les deux
                                    Expanded(flex: 4, child: right), // Colonne droite
                                  ],
                                )
                              : Column( // Sinon petit écran => l’un au-dessus de l’autre
                                  children: [
                                    left, // Image
                                    const SizedBox(height: 28), // Espace
                                    right, // Formulaire
                                  ],
                                );
                        },
                      ),
                    ),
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
//fin de la modification body

//bar nav
class _TopBar extends StatelessWidget { // Widget pour la barre du haut
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Container( // Zone de la topbar
      height: 64, // Hauteur fixe
      padding: const EdgeInsets.symmetric(horizontal: 18), // Marge intérieure gauche/droite
      decoration: const BoxDecoration( // Décoration
        color: Color(0xFFAEDDFF), // Couleur fond topbar
        boxShadow: [ // Ombre sous la barre
          BoxShadow(
            blurRadius: 14, // Flou de l’ombre
            offset: Offset(0, 4), // Décalage vers le bas
            color: Color(0x22000000), // Noir transparent
          ),
        ],
      ),
      child: Row( // Éléments sur une ligne
        children: [
          Container( // Container pour le logo
            width: 42, // largeur du logo
            height: 42, // hauteur du logo
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12), // bords arrondis
            ),
            child: ClipRRect( // Coupe l’image selon l’arrondi
              borderRadius: BorderRadius.circular(12), // même arrondi que le container
              child: Image.asset( // Image depuis assets
                "Logo_LAS'CAR.png",
                width: 100, // taille interne (pas obligatoire ici mais ok)
                height: 100,
                fit: BoxFit.cover, // Remplit en gardant proportions
              ),
            ),
          ),
          const Spacer(), // Pousse tout le reste vers la droite

          // Recherche (icône + texte)
          InkWell( // Widget cliquable
            onTap: () { // Quand on clique
              ScaffoldMessenger.of(context).showSnackBar( // Affiche un petit message en bas
                const SnackBar(
                  content: Text("Recherche cliquée"), // texte du snack
                ),
              );
            },
            borderRadius: BorderRadius.circular(8), // Arrondi zone de clic
            child: const Padding( // Ajoute du padding à la zone clickable
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Icon(Icons.search, color: Color(0xFF0B2D57)), // icône loupe
                  SizedBox(width: 6), // espace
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
          const SizedBox(width: 12), // espace entre recherche et profil

          // Bouton profil (ouvre le Drawer modifier)
          Builder( // Builder sert à avoir un context lié au Scaffold pour openDrawer()
            builder: (context) => Material( // Material pour l'effet "ripple" d'InkWell
              color: Colors.transparent, // Pas de fond
              child: InkWell(
                onTap: () {
                  Scaffold.of(context).openDrawer(); // Ouvre le menu Drawer
                },
                borderRadius: BorderRadius.circular(20), // arrondi zone click
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE8B5), // fond du bouton
                    borderRadius: BorderRadius.circular(20), // rond
                  ),
                  child: const Icon(
                    Icons.person, // icône profil
                    color: Color(0xFF0B2D57),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6), // espace
          const Icon(Icons.keyboard_arrow_down, color: Color(0xFF0B2D57)), // petite flèche
        ],
      ),
    );
  }
}
//fin de la nav

class _IllustrationCard extends StatelessWidget { // Carte image
  const _IllustrationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 360, // hauteur de l’image
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.35), // blanc transparent
        borderRadius: BorderRadius.circular(22), // arrondi
        boxShadow: const [
          BoxShadow(
            blurRadius: 26, // ombre floue
            offset: Offset(0, 14), // vers le bas
            color: Color(0x1E000000), // noir transparent
          ),
        ],
      ),
      child: ClipRRect( // coupe l’image avec arrondi
        borderRadius: BorderRadius.circular(22),
        child: Image.asset(
          "Voiture.png", // image voiture
          fit: BoxFit.cover, // remplit en gardant proportions
        ),
      ),
    );
  }
}

class _RegisterFormCard extends StatefulWidget { // Widget avec état (loading, controllers...)
  const _RegisterFormCard();

  @override
  State<_RegisterFormCard> createState() => _RegisterFormCardState(); // Crée l'objet état
}

class _RegisterFormCardState extends State<_RegisterFormCard> {
  final _formKey = GlobalKey<FormState>(); // Clé pour valider/reset le formulaire

  // Controllers pour récupérer les valeurs
  final _prenomC = TextEditingController(); // Garde le texte du champ prénom
  final _nomC = TextEditingController(); // Garde le texte du champ nom
  final _dateNaissanceC = TextEditingController(); // Texte date naissance
  final _ageC = TextEditingController(); // Texte âge
  final _telC = TextEditingController(); // Texte téléphone
  final _emailC = TextEditingController(); // Texte email
  final _mdpC = TextEditingController(); // Texte mot de passe

  bool _loading = false; // Sert à désactiver le bouton + afficher le spinner

  bool _isValidEmail(String v) => // Fonction qui teste si l’email ressemble à un email
      RegExp(r"^[^\s@]+@[^\s@]+\.[^\s@]+$").hasMatch(v); // Regex simple email

  bool _isValidDate(String v) => // Fonction qui teste le format jj/mm/aaaa
      RegExp(r"^\d{2}/\d{2}/\d{4}$").hasMatch(v); // Regex : 2 chiffres / 2 chiffres / 4 chiffres

  @override
  void dispose() { // Appelé quand le widget est détruit (important pour éviter fuite mémoire)
    _prenomC.dispose(); // Libère le controller
    _nomC.dispose();
    _dateNaissanceC.dispose();
    _ageC.dispose();
    _telC.dispose();
    _emailC.dispose();
    _mdpC.dispose();
    super.dispose(); // Appelle dispose() du parent
  }

  Future<void> _submit() async { // Fonction async: envoie les données à l'API
    final ok = _formKey.currentState?.validate() ?? false; // Lance tous les validate() des champs
    if (!ok) return; // Si un champ est invalide => stop

    setState(() => _loading = true); // Met loading à true => refresh UI

    try {
      final url = Uri.parse("https://jsonplaceholder.typicode.com/posts"); // URL API fake (test)
      final body = { // Données envoyées (Map)
        "prenom": _prenomC.text.trim(), // Prénom sans espaces au début/fin
        "nom": _nomC.text.trim(), // Nom
        "date_naissance": _dateNaissanceC.text.trim(), // Date
        "age": int.parse(_ageC.text.trim()), // Convertit le texte en int
        "telephone": _telC.text.trim(), // Téléphone
        "email": _emailC.text.trim(), // Email
        "password": _mdpC.text, // Mot de passe (ici en clair, juste pour test)
      };

      final res = await http.post( // Envoie une requête POST
        url, // vers l’URL
        headers: {"Content-Type": "application/json"}, // dit "j'envoie du JSON"
        body: jsonEncode(body), // Convertit la Map en JSON
      );

      if (!mounted) return; // Sécurité: si le widget n’existe plus, on arrête

      if (res.statusCode == 201 || res.statusCode == 200) { // Si succès
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Inscription envoyée à l’API ça marche !!")),
        );

        // preuve console pour ton dossier :
        // ignore: avoid_print
        print(res.body); // Affiche la réponse JSON dans la console

        _formKey.currentState?.reset(); // Reset les champs du formulaire (validation etc.)
        _prenomC.clear(); // Vide les controllers (texte)
        _nomC.clear();
        _dateNaissanceC.clear();
        _ageC.clear();
        _telC.clear();
        _emailC.clear();
        _mdpC.clear();
      } else { // Sinon erreur API
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur API: ${res.statusCode}")), // Affiche code erreur
        );
      }
    } catch (e) { // Si exception (ex: pas internet)
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(" Exception: $e")), // Affiche l’erreur
      );
    } finally { // Toujours exécuté (succès ou erreur)
      if (mounted) setState(() => _loading = false); // Stop loading + refresh UI
    }
  }

  @override
  Widget build(BuildContext context) { // UI du formulaire
    return Form( // Widget Form pour validation
      key: _formKey, // clé pour validate/reset
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Aligne à gauche
        children: [
          const Text(
            "Inscrivez-vous", // Titre du formulaire
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0B2D57),
            ),
          ),
          const SizedBox(height: 18), // Espace vertical

          _LabeledField( // Champ prénom (widget réutilisable)
            label: "Votre prénom",
            hint: "Prénom",
            controller: _prenomC, // Controller lié
            validator: (v) { // Fonction de validation
              if (v == null || v.trim().isEmpty) return "Prénom obligatoire"; // vide => erreur
              if (v.trim().length < 2) return "Au moins 2 caractères"; // trop court => erreur
              return null; // OK
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Votre nom",
            hint: "Nom",
            controller: _nomC,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Nom obligatoire";
              if (v.trim().length < 2) return "Au moins 2 caractères";
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Date de naissance",
            hint: "jj/mm/aaaa",
            controller: _dateNaissanceC,
            keyboardType: TextInputType.datetime, // Clavier adapté
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Date obligatoire";
              if (!_isValidDate(v.trim())) return "Format: jj/mm/aaaa"; // test regex
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Âge",
            hint: "Âge",
            controller: _ageC,
            keyboardType: TextInputType.number, // clavier numérique
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Âge obligatoire";
              final age = int.tryParse(v.trim()); // tente de convertir en int sans crash
              if (age == null) return "Âge invalide";
              if (age < 18) return "Minimum 18 ans";
              if (age > 99) return "Âge invalide";
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Votre téléphone",
            hint: "Téléphone",
            controller: _telC,
            keyboardType: TextInputType.phone,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Téléphone obligatoire";
              final digits = v.replaceAll(RegExp(r"\D"), ""); // enlève tout sauf chiffres
              if (digits.length < 8) return "Numéro trop court";
              if (digits.length > 15) return "Numéro trop long";
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Votre adresse e-mail",
            hint: "E-mail",
            controller: _emailC,
            keyboardType: TextInputType.emailAddress, // clavier email
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Email obligatoire";
              if (!_isValidEmail(v.trim())) return "Email invalide";
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Votre mot de passe",
            hint: "Mot de passe",
            controller: _mdpC,
            obscure: true, // cache le texte MDP
            validator: (v) {
              if (v == null || v.isEmpty) return "Mot de passe obligatoire";
              if (v.length < 8) return "Minimum 8 caractères";
              return null;
            },
          ),
          const SizedBox(height: 18),

          SizedBox( // Taille fixe du bouton
            width: 170,
            height: 44,
            child: ElevatedButton(
              onPressed: _loading ? null : _submit, // Si loading=true => bouton désactivé
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B2D57),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: _loading
                  ? const SizedBox( // Si loading => petit spinner
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text( // Sinon texte normal
                      "S'inscrire",
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

// Version corrigée (avec controller) — à garder en fin de fichier
class _LabeledField extends StatelessWidget { // Widget réutilisable pour un champ label + input
  final String label; // Texte au-dessus du champ
  final String hint; // Placeholder du champ
  final bool obscure; // Si true => mot de passe masqué
  final TextInputType? keyboardType; // Type de clavier (numérique, email, etc.)
  final String? Function(String?)? validator; // Fonction de validation (peut être null)
  final TextEditingController? controller; // Controller (pour lire/écrire le texte)

  const _LabeledField({
    required this.label, // label obligatoire
    required this.hint, // hint obligatoire
    this.obscure = false, // par défaut pas masqué
    this.keyboardType, // optionnel
    this.validator, // optionnel
    this.controller, // optionnel
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column( // label + champ en vertical
      crossAxisAlignment: CrossAxisAlignment.start, // aligné à gauche
      children: [
        Text( // Affiche le label
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0B2D57),
          ),
        ),
        const SizedBox(height: 8), // espace entre label et champ
        SizedBox(
          height: 58, // hauteur du champ
          child: TextFormField( // champ de formulaire (gère validation)
            controller: controller, // lie le champ au controller
            obscureText: obscure, // si true => masque le texte
            keyboardType: keyboardType, // type de clavier
            validator: validator, // validation quand on appelle form.validate()
            decoration: InputDecoration( // décoration du champ
              hintText: hint, // texte grisé dans le champ
              hintStyle: const TextStyle(color: Color(0xFFB7C4D6)), // couleur du hint
              filled: true, // remplit le champ
              fillColor: Colors.white, // fond blanc
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10), // padding interne
              border: OutlineInputBorder( // bord du champ
                borderRadius: BorderRadius.circular(8), // arrondi
                borderSide: BorderSide.none, // pas de bord visible
              ),
              errorStyle: const TextStyle(height: 1.0), // réduit la hauteur du texte d'erreur
            ),
          ),
        ),
      ],
    );
  }
}

// Tu envoies les données vers : jsonplaceholder.typicode.com
// C’est une API FAKE (de test).
// Elle fait semblant d’enregistrer les données…
// - Elle ne les sauvegarde pas vraiment
// - Tu ne peux pas les récupérer plus tard
// - Elle renvoie juste une réponse 201 pour simuler un succès
