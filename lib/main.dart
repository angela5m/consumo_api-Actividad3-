import 'package:flutter/material.dart';
import 'models/joke.dart';
import 'services/api_service.dart';

void main() {
  runApp(const ChuckNorrisApp());
}

class ChuckNorrisApp extends StatelessWidget {
  const ChuckNorrisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chuck Norris Jokes',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const JokeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class JokeScreen extends StatefulWidget {
  const JokeScreen({super.key});

  @override
  State<JokeScreen> createState() => _JokeScreenState();
}

class _JokeScreenState extends State<JokeScreen> {
  final ApiService apiService = ApiService();
  late Future<Joke> futureJoke;

  @override
  void initState() {
    super.initState();
    futureJoke = apiService.fetchRandomJoke();
  }

  void _reloadJoke() {
    setState(() {
      futureJoke = apiService.fetchRandomJoke();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chuck Norris Jokes')),
      body: FutureBuilder<Joke>(
        future: futureJoke,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('No se encontró ninguna broma'));
          } else {
            final joke = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(joke.iconUrl, height: 100),
                  const SizedBox(height: 20),
                  Text(
                    joke.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton.icon(
                    onPressed: _reloadJoke,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Otra broma'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
