
import 'package:material_ui/material_ui.dart';

void main() => runApp(const KartuNamaApp());

class KartuNamaApp extends StatelessWidget {
  const KartuNamaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kartu Nama Digital',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF02569B),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF02569B),
          brightness: Brightness.dark,
        ),
      ),
      home: const HalamanProfil(),
    );
  }
}

class HalamanProfil extends StatelessWidget {
  const HalamanProfil({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kartu Nama Digital'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            ClipOval(
  child: Image.asset(
    'assets/images/profil.jpeg',
    width: 112,
    height: 112,
    fit: BoxFit.cover,
  ),
),
            const SizedBox(height: 16),
            Text(
              'Dwi Nina Putri Anakampun',
              style: teks.headlineSmall,
            ),
            Text(
              'Mahasiswa Ilmu Komputer · UNIMED',
              style: teks.bodyMedium?.copyWith(
                color: skema.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),
            const Wrap(
              spacing: 8,
              children: [
                Chip(label: Text('Flutter')),
                Chip(label: Text('Dart')),
                Chip(label: Text('UI/UX')),
              ],
            ),
            const SizedBox(height: 16),
            const Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.email_outlined),
                    title: Text('dwininaputrianakampun12@gmail.com'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone_outlined),
                    title: Text('+62 82175674495'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.location_on_outlined),
                    title: Text('Medan, Sumatera Utara'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const TombolIkuti(),
          ],
        ),
      ),
    );
  }
}

class TombolIkuti extends StatefulWidget {
  const TombolIkuti({super.key});

  @override
  State<TombolIkuti> createState() => _TombolIkutiState();
}

class _TombolIkutiState extends State<TombolIkuti> {
  bool _diikuti = false;
  int _pengikut = 128;

  void _ubah() {
    setState(() {
      _diikuti = !_diikuti;
      _pengikut += _diikuti ? 1 : -1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _diikuti ? 'Anda mengikuti Dwi' : 'Batal mengikuti',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('$_pengikut pengikut'),
        const SizedBox(height: 8),
        _diikuti
            ? OutlinedButton.icon(
                onPressed: _ubah,
                icon: const Icon(Icons.check),
                label: const Text('Diikuti'),
              )
            : FilledButton.icon(
                onPressed: _ubah,
                icon: const Icon(Icons.person_add),
                label: const Text('Ikuti'),
              ),
      ],
    );
  }
}
