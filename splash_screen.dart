import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/database_helper.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CORE TERMINAL AUDIT')),
      body: FutureBuilder<List<Flashcard>>(
        future: DatabaseHelper.instance.readAllCards(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF00FFFF)),
            );
          }

          final cards = snapshot.data!;
          final learned = cards.where((c) => c.isLearned).length;
          final unlearned = cards.length - learned;

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'SYSTEM INTEGRITY REPORT:',
                  style: TextStyle(
                    color: Color(0xFF00FFFF),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 24),
                _buildStatTile(
                  'TOTAL SYNCED GRIDS',
                  cards.length.toString(),
                  const Color(0xFF00FFFF),
                ),
                _buildStatTile(
                  'DECODED CORE WORDS (LEARNED)',
                  learned.toString(),
                  const Color(0xFF39FF14),
                ),
                _buildStatTile(
                  'PENDING MEMORY FILES',
                  unlearned.toString(),
                  const Color(0xFFFF007F),
                ),
                const Spacer(),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A0420),
                    border: Border.all(color: const Color(0xFFFF007F)),
                  ),
                  child: const Text(
                    '>> STATUS: OPERATIONAL\n>> WEB GRAPHICS: ACTIVE\n>> DB MODE: MEMORY EMULATION RUNNING',
                    style: TextStyle(
                      fontFamily: 'monospace',
                      color: Color(0xFFFF007F),
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatTile(String label, String value, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF13092D),
        border: Border.all(color: color.withOpacity(0.5)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: color,
              shadows: [Shadow(color: color, blurRadius: 8)],
            ),
          ),
        ],
      ),
    );
  }
}
