import 'package:flutter/material.dart';
import 'package:list_pass_func_lift_states_up/EXERCISE-4/main.dart';
import 'package:list_pass_func_lift_states_up/EXERCISE-4/model/joke.dart';

class JokesMenu extends StatefulWidget {
  const JokesMenu({super.key, required this.jokes});
  final List<Joke> jokes;

  @override
  State<JokesMenu> createState() => _JokesMenuState();
}

class _JokesMenuState extends State<JokesMenu> {
  int bestJokeId = -1;
  late final List<Joke> _jokes = widget.jokes;

  void setBestJoke(int newBestId) {
    setState(() {
      if(bestJokeId == newBestId) {
        bestJokeId = -1;
      } else {
        bestJokeId = newBestId;
      }
      
      for (var joke in _jokes) {
        if (joke.id == bestJokeId) {
          joke.isFavorite = true;
        } else {
          joke.isFavorite = false;
        }
      }
      
    });
  }

  List<Widget> getFavoriteCard() {
    return _jokes
        .map(
          (item) =>
              FavoriteCard(joke: item, onPressed: () => setBestJoke(item.id)),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: SingleChildScrollView(child: Column(children: getFavoriteCard())),
    );
  }
}

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({super.key, required this.joke, required this.onPressed});
  final Joke joke;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(joke.description),
              ],
            ),
          ),
          IconButton(
            onPressed: onPressed,
            icon: Icon(
              joke.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: joke.isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
