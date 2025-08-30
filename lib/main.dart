
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Musica para los buenos oídos'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  final List<Map<String, String>> emergencySounds = [
    {'label': '🎭😭💔 Lloremos como señora dolida', 'file': 'Dolida.mp3'},
    {'label': '🎸🤘🔥 ¿Alguito de Rock?', 'file': 'Rock.mp3'},
    {'label': '💖🌹🎶 El amor en una canción', 'file': 'Amor.mp3'},
    {'label': '🍺😱👻 ¿Polita o miedo?', 'file': 'Pola.mp3'},
  ];

  void _playSound(String fileName) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('audio/$fileName'));
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.black, // fondo negro
    appBar: AppBar(
      backgroundColor: Colors.brown[900], // barra marrón oscuro
      title: const Text(
        'Musica para los buenos oídos',
        style: TextStyle(color: Colors.orangeAccent),
      ),
    ),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Veamos que canciones de la vieja escuela conoces:',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'Courier', 
              color: Colors.orangeAccent, // texto que resalta sobre negro
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          ...emergencySounds.map((sound) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(250, 60),
                    backgroundColor: Colors.orange[200], 
                    foregroundColor: Colors.brown[900], 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4), 
                      side: const BorderSide(color: Colors.brown, width: 1), 
                    ),
                    textStyle: const TextStyle(
                      fontSize: 18,
                      fontFamily: 'Courier',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  icon: const Icon(Icons.music_note, size: 28),
                  label: Text(sound['label']!),
                  onPressed: () => _playSound(sound['file']!),
                ),
              )),
        ],
      ),
    ),
  );
}
}
