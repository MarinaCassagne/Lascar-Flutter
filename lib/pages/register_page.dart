import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,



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
        child: const Text("2025 LASCAR"),
      ),
    ],
  ),
),
 // <- ici on ferme bien bottomNavigationBar
// fin du footer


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
              color: Colors.white.withOpacity(.9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.directions_car, color: Color(0xFF184E77)),
          ),
          const SizedBox(width: 12),
          const Text(
            "LAS'CAR",
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.5,
              color: Color(0xFF0B2D57),
            ),
          ),
          const Spacer(),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(0xFFFFE8B5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.person, color: Color(0xFF0B2D57)),
          ),
          const SizedBox(width: 10),
          const Icon(Icons.keyboard_arrow_down, color: Color(0xFF0B2D57)),
        ],
      ),
    );
  }
}

class _IllustrationCard extends StatelessWidget {
  const _IllustrationCard();

  @override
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

class _RegisterFormCard extends StatelessWidget {
  const _RegisterFormCard();

  @override
  Widget build(BuildContext context) {
    return Column(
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

        _LabeledField(label: "Votre prénom", hint: "Prénom"),
        const SizedBox(height: 14),
        _LabeledField(label: "Votre nom", hint: "Nom"),
        const SizedBox(height: 14),
        _LabeledField(
          label: "Âge",
          hint: "Âge",
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 14),
        _LabeledField(
          label: "Votre téléphone",
          hint: "Téléphone",
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 14),
        _LabeledField(
          label: "Votre adresse e-mail",
          hint: "E-mail",
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        _LabeledField(
          label: "Votre mot de passe",
          hint: "Mot de passe",
          obscure: true,
        ),
        const SizedBox(height: 18),

        SizedBox(
          width: 140,
          height: 44,
          child: ElevatedButton(
            onPressed: () {},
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
    );
  }
}

class _LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final bool obscure;
  final TextInputType? keyboardType;

  const _LabeledField({
    required this.label,
    required this.hint,
    this.obscure = false,
    this.keyboardType,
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
          height: 42,
          child: TextField(
            obscureText: obscure,
            keyboardType: keyboardType,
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
            ),
          ),
        ),
      ],
    );
  }
}
