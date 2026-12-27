import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

enum Sens { dinarVersEuro, euroVersDinar }

const double tauxEuro = 3.4;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TP1 App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      home: const ConvertisseurPage(),
    );
  }
}

class ConvertisseurPage extends StatefulWidget {
  const ConvertisseurPage({super.key});

  @override
  State<ConvertisseurPage> createState() => _ConvertisseurPageState();
}

class _ConvertisseurPageState extends State<ConvertisseurPage> {
  final TextEditingController _montantController = TextEditingController();
  Sens _sens = Sens.dinarVersEuro;
  String _resultat = '';

  @override
  void dispose() {
    _montantController.dispose();
    super.dispose();
  }

  void _convertir() {
    final texte = _montantController.text.trim().replaceAll(',', '.');
    final montant = double.tryParse(texte);

    setState(() {
      if (montant == null) {
        _resultat = 'Veuillez saisir un montant valide !';
      } else if (_sens == Sens.euroVersDinar) {
        final dinars = montant * tauxEuro;
        _resultat = 'Le résultat est ${dinars.toStringAsFixed(3)} dinars !';
      } else {
        final euros = montant / tauxEuro;
        _resultat = 'Le résultat est ${euros.toStringAsFixed(3)} euros !';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text('TP1 App'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _montantController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
                ],
                decoration: const InputDecoration(labelText: 'Montant'),
              ),
              const SizedBox(height: 20),
              RadioGroup<Sens>(
                groupValue: _sens,
                onChanged: (Sens? valeur) {
                  setState(() {
                    _sens = valeur!;
                    _resultat = '';
                  });
                },
                child: const Column(
                  children: [
                    RadioListTile<Sens>(
                      title: Text('Dinar ➡️ Euro'),
                      value: Sens.dinarVersEuro,
                    ),
                    RadioListTile<Sens>(
                      title: Text('Euro ➡️ Dinar'),
                      value: Sens.euroVersDinar,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _resultat,
                style: const TextStyle(color: Colors.red, fontSize: 18),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _convertir,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple.shade200,
                  fixedSize: const Size(200, 50),
                ),
                child: const Text('CONVERTIR', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
