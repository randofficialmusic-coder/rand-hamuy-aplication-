import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _launchURL() async {
    final Uri url = Uri.parse('https://github.com/Bawan/cyber_flashcards');
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060214),
      appBar: AppBar(
        title: const Text('ARCHITECT BRIEFING'),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24.0),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // لۆگۆی نێۆن بە ستایلی سایبەر
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF00FFFF), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00FFFF).withOpacity(0.3),
                      blurRadius: 15,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: const CircleAvatar(
                  radius: 45,
                  backgroundColor: Color(0xFF13092D),
                  child: Icon(
                    Icons.terminal_rounded,
                    size: 45,
                    color: Color(0xFFFF007F),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Bawan',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                  shadows: [Shadow(color: Color(0xFF00FFFF), blurRadius: 10)],
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Project: Cyber Neon Flashcards',
                style: TextStyle(
                    color: Color(0xFFFF007F), fontWeight: FontWeight.w600),
              ),
              const Text(
                'Specialization: Mobile Technology Architecture',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 30),
              // دوگمەی بەستەری گیتھەب
              ElevatedButton.icon(
                onPressed: _launchURL,
                icon: const Icon(Icons.code_rounded),
                label: const Text('SOURCE REPOSITORY',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, letterSpacing: 1)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF13092D),
                  foregroundColor: const Color(0xFF00FFFF),
                  side: const BorderSide(color: Color(0xFF00FFFF)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  elevation: 5,
                  shadowColor: const Color(0xFF00FFFF),
                ),
              ),
              const Divider(height: 60, color: Color(0xFF13092D)),
              // پرۆتۆکۆلەکانی کارکردنی ئەپەکە
              Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '⚡ SYSTEM OPERATIONAL PROTOCOLS:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: Color(0xFFFF007F),
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildProtocolRow('1',
                        'Sync linguistic memory modules via the main core interface.'),
                    _buildProtocolRow('2',
                        'Tap cards to execute 3D decryption flip sequences instantly.'),
                    _buildProtocolRow('3',
                        'Inject custom external data via the terminal input panel.'),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              const Text(
                '© 2026 Language Learning Matrix. All Protocols Secured.',
                style: TextStyle(
                    color: Colors.grey, fontSize: 10, letterSpacing: 1),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProtocolRow(String num, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '>> ',
            style: TextStyle(
                color: Color(0xFF00FFFF),
                fontFamily: 'monospace',
                fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              text,
              // لێرەدا ڕەنگەکە چاککراوە بۆ white70 کە ستانداردە و کێشە دروست ناکات
              style: const TextStyle(
                  color: Colors.white70, fontSize: 14, height: 1.3),
            ),
          ),
        ],
      ),
    );
  }
}
