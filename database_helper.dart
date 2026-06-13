import 'dart:math';
import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/database_helper.dart';
import 'about_screen.dart'; // ١. لێرەدا فایلی ئەباوت ئایمپۆرت کراوە

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Flashcard> _cards = [];
  int _currentIndex = 0;
  bool _showFront = true;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchCards();
  }

  Future<void> _fetchCards() async {
    final data = await DatabaseHelper.instance.readAllCards();
    setState(() {
      _cards = data;
      _isLoading = false;
      _showFront = true;
    });
  }

  void _toggleCard() {
    setState(() => _showFront = !_showFront);
  }

  Future<void> _markAsLearned() async {
    if (_cards.isEmpty) return;
    final currentCard = _cards[_currentIndex];
    currentCard.isLearned = !currentCard.isLearned;
    await DatabaseHelper.instance.update(currentCard);
    _fetchCards();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ٢. لێرەدا ئەپ بارەکە نوێکراوەتەوە بە دوگمەی گواستنەوە
      appBar: AppBar(
        title: const Text('NEON MEMORY MATRIX'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline_rounded,
                color: Color(0xFF00FFFF)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF00FFFF)))
          : _cards.isEmpty
              ? const Center(
                  child: Text('No matrix grids loaded. Add cards in terminal.',
                      style: TextStyle(color: Colors.grey)))
              : Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Card ${_currentIndex + 1} of ${_cards.length}',
                          style: const TextStyle(
                              color: Color(0xFFFF007F),
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      GestureDetector(
                        onTap: _toggleCard,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 400),
                          transitionBuilder:
                              (Widget child, Animation<double> animation) {
                            final rotate =
                                Tween(begin: pi, end: 0.0).animate(animation);
                            return AnimatedBuilder(
                              animation: rotate,
                              child: child,
                              builder: (context, child) {
                                final isUnder =
                                    (ValueKey(_showFront) != child!.key);
                                var tilt =
                                    ((animation.value - 0.5).abs() - 0.5) *
                                        0.003;
                                tilt *= isUnder ? -1.0 : 1.0;
                                final value = isUnder
                                    ? min(rotate.value, pi / 2)
                                    : rotate.value;
                                return Transform(
                                  transform: Matrix4.rotationY(value)
                                    ..setEntry(3, 0, tilt),
                                  alignment: Alignment.center,
                                  child: child,
                                );
                              },
                            );
                          },
                          child: _showFront
                              ? _buildCardFace(_cards[_currentIndex].word,
                                  'FRONT / WORD', const Color(0xFF00FFFF))
                              : _buildCardFace(
                                  _cards[_currentIndex].translation,
                                  'BACK / TRANSLATION',
                                  const Color(0xFFFF007F)),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back_ios_new,
                                color: Color(0xFF00FFFF)),
                            onPressed: _currentIndex > 0
                                ? () => setState(() {
                                      _currentIndex--;
                                      _showFront = true;
                                    })
                                : null,
                          ),
                          ElevatedButton.icon(
                            onPressed: _markAsLearned,
                            icon: Icon(
                                _cards[_currentIndex].isLearned
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: Colors.black),
                            label: Text(
                                _cards[_currentIndex].isLearned
                                    ? 'LEARNED'
                                    : 'MARK LEARNED',
                                style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _cards[_currentIndex].isLearned
                                  ? const Color(0xFF39FF14)
                                  : const Color(0xFF00FFFF),
                              shadowColor: const Color(0xFF00FFFF),
                              elevation: 8,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.arrow_forward_ios,
                                color: Color(0xFF00FFFF)),
                            onPressed: _currentIndex < _cards.length - 1
                                ? () => setState(() {
                                      _currentIndex++;
                                      _showFront = true;
                                    })
                                : null,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
    );
  }

  Widget _buildCardFace(String text, String label, Color neonColor) {
    return Container(
      key: ValueKey(text),
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF13092D),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: neonColor, width: 2),
        boxShadow: [
          BoxShadow(
              color: neonColor.withOpacity(0.3),
              blurRadius: 15,
              spreadRadius: 2)
        ],
      ),
      child: Stack(
        children: [
          Positioned(
              top: 16,
              left: 16,
              child: Text(label,
                  style: TextStyle(
                      color: neonColor.withOpacity(0.6),
                      fontSize: 10,
                      letterSpacing: 1))),
          Positioned(
              top: 16,
              right: 16,
              child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                      border: Border.all(color: neonColor),
                      borderRadius: BorderRadius.circular(5)),
                  child: Text(_cards[_currentIndex].difficulty.toUpperCase(),
                      style: TextStyle(color: neonColor, fontSize: 10)))),
          Center(
              child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(text,
                      style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                      textAlign: TextAlign.center))),
        ],
      ),
    );
  }
}
