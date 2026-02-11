import 'package:flutter/material.dart';
// Page d'inscription principale
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override//“Je suis en train de remplacer une méthode qui existe déjà dans la classe parent.”
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

  //  ICI on ajoute le Drawer --> pour un menu burgeur
  drawer: Drawer(
    child: SafeArea(
      child: ListView(
        padding: EdgeInsets.zero,
        children: const [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Color(0xFFAEDDFF),
            ),
            child: Text(
              "Menu",
              style: TextStyle(//On ouvre le texteStyle pour le modifier
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0B2D57),
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Sincrire"),
          ),
          ListTile(//représenter le deuxiéme choix du menu 
            leading: Icon(Icons.settings),//l'icone
            title: Text("Se connecter"),
          ),
       
        ],
      ),
    ),
  ),
//fin de la modification du bouton menu

      // FOOTER ICI (et pas dans le Column)
 bottomNavigationBar: Padding(
  padding: const EdgeInsets.all(12),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      // Logos réseaux isolés
      Row(
        children: [
          InkWell(//permet l'isolement Instagrame
            onTap: () {
              print("Instagram");
            },
            child: Image.asset("Instagram.png", width: 40, height: 40),
          ),
          const SizedBox(width: 16),

          InkWell(//permet l'isolement Facebook
            onTap: () {
              print("Facebook");
            },
            child: Image.asset("Facebook.png", width: 40, height: 40),
          ),
          const SizedBox(width: 16),

          InkWell(//permet l'isolement Twitter
            onTap: () {
              print("Twitter");
            },
            child: Image.asset("Twitter.png", width: 40, height: 40),
          ),
        ],
      ),

      ElevatedButton(// Bouton lacar 2025 c
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade300,
          foregroundColor: const Color(0xFF0B2D57),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        child: const Text("c 2025 LASCAR"),
      ),
    ],
  ),
),
 // <- ici on ferme bien bottomNavigationBar
// fin du footer




//Début du corps
body: Container(
  width: double.infinity,//responsive
  height: double.infinity,
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [//dégradée de couleurs
        Color(0xFFBFE6FF),
        Color(0xFFEAF6FF),
      ],
    ),
  ),
//début des grids
        child: SafeArea(
          child: Column(
            children: [
              const _TopBar(),

              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1050),
                      child: LayoutBuilder(
                        builder: (context, c) {
                          final isWide = c.maxWidth >= 900;

                          final left = const _IllustrationCard();
                          final right = const _RegisterFormCard();

                          return isWide
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(flex: 5, child: left),
                                    const SizedBox(width: 40),
                                    Expanded(flex: 4, child: right),
                                  ],
                                )
                              : Column(
                                  children: [
                                    left,
                                    const SizedBox(height: 28),
                                    right,
                                  ],
                                );
                                // Bouton profil (ouvre le Drawer)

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
class _TopBar extends StatelessWidget {
  const _TopBar();

  @override//“Je suis en train de remplacer une méthode qui existe déjà dans la classe parent.”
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
       width: 100,   // ← agrandit ici
    height: 100,  // ← agrandit ici
      fit: BoxFit.cover,
    ),
  ),
),


          const Spacer(),

          // Recherche (icône + texte)
          InkWell(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Recherche cliquée"),
                ),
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

          // Bouton profil (ouvre le Drawer modifier)
          Builder(
            builder: (context) => Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Scaffold.of(context).openDrawer();
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE8B5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.person,
                    color: Color(0xFF0B2D57),
                  ),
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

//fin de la nav







class _IllustrationCard extends StatelessWidget {
  const _IllustrationCard();

  @override//“Je suis en train de remplacer une méthode qui existe déjà dans la classe parent.”
  Widget build(BuildContext context) {
    return Container(
      height: 360,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.35),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            blurRadius: 26,
            offset: Offset(0, 14),
            color: Color(0x1E000000),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Image.asset(
          "Voiture.png",
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _RegisterFormCard extends StatefulWidget {
  const _RegisterFormCard();

  @override
  State<_RegisterFormCard> createState() => _RegisterFormCardState();
}

//--------------Regeste-------------
class _RegisterFormCardState extends State<_RegisterFormCard> {
  final _formKey = GlobalKey<FormState>();

  bool _isValidEmail(String v) =>//condition mail
      RegExp(r"^[^\s@]+@[^\s@]+\.[^\s@]+$").hasMatch(v);//caractére obligatoire + autoriser 

  bool _isValidDate(String v) => 
      RegExp(r"^\d{2}/\d{2}/\d{4}$").hasMatch(v); // jj/mm/aaaa

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Inscrivez-vous",
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0B2D57),
            ),
          ),
          const SizedBox(height: 18),

          _LabeledField(
            label: "Votre prénom",
            hint: "Prénom",
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Prénom obligatoire";//les conditions
              if (v.trim().length < 2) return "Au moins 2 caractères";//les conditions
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Votre nom",
            hint: "Nom",
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Nom obligatoire";//les conditions
              if (v.trim().length < 2) return "Au moins 2 caractères";//les conditions
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Date de naissance",
            hint: "jj/mm/aaaa",
            keyboardType: TextInputType.datetime,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Date obligatoire";//les conditions
              if (!_isValidDate(v.trim())) return "Format: jj/mm/aaaa";//les conditions
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Âge",
            hint: "Âge",
            keyboardType: TextInputType.number,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Âge obligatoire";//les conditions
              final age = int.tryParse(v.trim());
              if (age == null) return "Âge invalide";//les conditions
              if (age < 18) return "Minimum 18 ans";//les conditions
              if (age > 99) return "Âge invalide";//les conditions
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Votre téléphone",
            hint: "Téléphone",
            keyboardType: TextInputType.phone,
            validator: (v) {
              if (v == null || v.trim().isEmpty) return "Téléphone obligatoire";//les conditions
              final digits = v.replaceAll(RegExp(r"\D"), "");
              if (digits.length < 8) return "Numéro trop court";//les conditions
              if (digits.length > 15) return "Numéro trop long";//les conditions
              return null;
            },
          ),
          const SizedBox(height: 14),

          _LabeledField(
            label: "Votre adresse e-mail",
            hint: "E-mail",
            keyboardType: TextInputType.emailAddress,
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
            obscure: true,
            validator: (v) {
              if (v == null || v.isEmpty) return "Mot de passe obligatoire";
              if (v.length < 8) return "Minimum 8 caractères";
              return null;
            },
          ),
          const SizedBox(height: 18),

          SizedBox(
            width: 140,
            height: 44,
            child: ElevatedButton(
              onPressed: () {
                final ok = _formKey.currentState?.validate() ?? false;
                if (!ok) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Formulaire valide")),//prévien l'utilisateur
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0B2D57),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: const Text(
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

//conditions du formulaire d'inscription
class _LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final bool obscure;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _LabeledField({
    required this.label,
    required this.hint,
    this.obscure = false,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0B2D57),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 58, // un peu plus haut pour afficher l'erreur
          child: TextFormField(
            obscureText: obscure,
            keyboardType: keyboardType,
            validator: validator, // c'est ça qui active les conditions
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFFB7C4D6)),
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              errorStyle: const TextStyle(height: 1.0),
            ),
          ),
        ),
      ],
    );
  }
}

//fin du formulaire


  