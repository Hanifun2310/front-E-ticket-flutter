import 'package:flutter/material.dart';
import 'dart:math';

class Profile extends StatefulWidget {
  const Profile({super.key, required this.title});
  final String title;

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  List <String> _kataKata = [
    'Waktu adalah aset yang paling berharga, gunakanlah dengan bijak.',
    'Kesalahan kemarin adalah pelajaran berharga untuk hari ini.',
    'Hal-hal besar selalu dimulai dari langkah-langkah kecil.',
    'Jangan bandingkan prosesmu dengan hasil orang lain.',
    'Kesehatan adalah kekayaan yang paling nyata dalam hidup.',
    'Satu kebaikan kecil hari ini bisa berarti besar bagi orang lain.',
    'Fokuslah pada solusi, bukan hanya pada masalah yang ada.',
    'Setiap hari adalah kesempatan baru untuk menjadi lebih baik.',
    'Kerja keras tidak akan mengkhianati hasil akhir.',
    'Bersyukur atas apa yang dimiliki adalah kunci kebahagiaan.'
  ];

  String _kalimatsekarang = 'Klik emma untuk mulai!';

  void _ubahKalimat() {
    setState(() {
      // setState memberitahu Flutter untuk merender ulang UI
      int index = Random().nextInt(_kataKata.length);
      _kalimatsekarang = _kataKata[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            InkWell(
              onTap: () {
                _ubahKalimat();
              },
              child: profile(),
            ),
            SizedBox(height: 20),
            const Text('kata-kata dari emma:',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            CardKalimat(teks: _kalimatsekarang),
          ],
        ),
      ),
      // floatingActionButton: ElevatedButton(
      //   onPressed: _ubahKalimat,
      //   child: const Icon(Icons.add),       
      // ),
    );
  }

}

class CardKalimat extends StatelessWidget {
  final String teks; // Data yang diterima dari luar

  const CardKalimat({super.key, required this.teks});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue.shade500,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        teks,
        style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class profile extends StatelessWidget {
  const profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: 
      CircleAvatar(
        radius: 50,
        backgroundImage: AssetImage('assets/images/emma.jpg'),
      ),
    );
  }
}