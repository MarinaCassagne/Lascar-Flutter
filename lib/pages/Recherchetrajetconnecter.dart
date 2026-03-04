import 'package:flutter/material.dart'; // Les widgets Flutter (Scaffold, Text, Column, etc.)

class Recherchetrajetconnecter extends StatelessWidget {
  const Recherchetrajetconnecter ({super.key});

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
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
              _TopBar(), //  NE PAS TOUCHER (demandé)
              Expanded(
                child: _SearchTripBody(), // AJOUT : écran "Rechercher un trajet"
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
  Navigator.pushNamed(context, '/Recherchetrajetconnecter');//redirection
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
                    color: const Color.fromARGB(255, 23, 255, 2),//font utilissateur
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.person,
                    color:  Color(0xFF0B2D57),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Icon(Icons.keyboard_arrow_down, color: Color.fromARGB(255, 0, 0, 0)),
        ],
      ),
    );
  }
}

/// Corps central (entre TopBar et BottomBar) : "Rechercher un trajet"
class _SearchTripBody extends StatelessWidget {
  const _SearchTripBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(left: 26, right: 26, top: 28, bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SizedBox(height: 10),
            Text(
              "Rechercher un trajet",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0B2D57),
              ),
            ),
            SizedBox(height: 18),
            _SearchTripFormRow(),
          ],
        ),
      ),
    );
  }
}

class _SearchTripFormRow extends StatefulWidget {
  const _SearchTripFormRow();

  @override
  State<_SearchTripFormRow> createState() => _SearchTripFormRowState();
}

class _SearchTripFormRowState extends State<_SearchTripFormRow> {
  final _fromCtrl = TextEditingController();
  final _toCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();

  int? _passengers;

  @override
  void dispose() {
    _fromCtrl.dispose();
    _toCtrl.dispose();
    _dateCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 2),
      initialDate: now,
    );

    if (picked != null) {
      final dd = picked.day.toString().padLeft(2, '0');
      final mm = picked.month.toString().padLeft(2, '0');
      final yyyy = picked.year.toString();
      _dateCtrl.text = "$dd/$mm/$yyyy";
      setState(() {});
    }
  }

  void _search() {

  Navigator.pushNamed(context, '/Listetrajets');//redirection au click
    // TODO: branche ta recherche ici
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Recherche Valide: ${_fromCtrl.text} → ${_toCtrl.text} | ${_dateCtrl.text} | passagers: ${_passengers ?? "-"}",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final isWide = c.maxWidth >= 980;

        final fieldWidth = isWide
            ? (c.maxWidth - 16 * 4 - 140) / 4
            : (c.maxWidth - 16) / 2;

        return Wrap(
          spacing: 16,
          runSpacing: 16,
          crossAxisAlignment: WrapCrossAlignment.end,
          children: [
            SizedBox(
              width: fieldWidth.clamp(240, 380),
              child: _LabeledTextField(
                label: "Adresse de départ",
                hint: "Adresse de départ",
                controller: _fromCtrl,
                icon: Icons.location_on_outlined,
              ),
            ),
            SizedBox(
              width: fieldWidth.clamp(240, 380),
              child: _LabeledTextField(
                label: "Adresse d'arrivée",
                hint: "Adresse d'arrivée",
                controller: _toCtrl,
                icon: Icons.flag_outlined,
              ),
            ),
            SizedBox(
              width: fieldWidth.clamp(240, 380),
              child: _LabeledTextField(
                label: "Date de départ",
                hint: "Date de départ",
                controller: _dateCtrl,
                readOnly: true,
                icon: Icons.calendar_today_outlined,
                onTap: _pickDate,
              ),
            ),
            SizedBox(
              width: fieldWidth.clamp(240, 380),
              child: _LabeledDropdown<int>(
                label: "Nombre de passager",
                hint: "Nombre de passager",
                value: _passengers,
                items: List.generate(8, (i) => i + 1),
                onChanged: (v) => setState(() => _passengers = v),
              ),
            ),
            SizedBox(
              width: isWide ? 140 : fieldWidth.clamp(240, 380),
              height: 44,
              child: ElevatedButton(
                onPressed: _search,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B2D57),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Rechercher",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _LabeledTextField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final IconData? icon;
  final bool readOnly;
  final VoidCallback? onTap;

  const _LabeledTextField({
    required this.label,
    required this.hint,
    required this.controller,
    this.icon,
    this.readOnly = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0B2D57),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 44,
          child: TextFormField(
            controller: controller,
            readOnly: readOnly,
            onTap: onTap,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 13),
              prefixIcon: icon == null
                  ? null
                  : Icon(icon, size: 18, color: const Color(0xFF0B2D57)),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: Color(0xFF0B2D57), width: 1.2),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LabeledDropdown<T> extends StatelessWidget {
  final String label;
  final String hint;
  final T? value;
  final List<T> items;
  final ValueChanged<T?> onChanged;

  const _LabeledDropdown({
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0B2D57),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 44,
          child: DropdownButtonFormField<T>(
            value: value,
            onChanged: onChanged,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    const BorderSide(color: Color(0xFF0B2D57), width: 1.2),
              ),
            ),
            hint: Text(
              hint,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
            ),
            items: items
                .map(
                  (e) => DropdownMenuItem<T>(
                    value: e,
                    child: Text(e.toString()),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
