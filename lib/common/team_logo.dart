import 'package:flutter/material.dart';

class TeamLogo extends StatelessWidget {
  const TeamLogo({
    super.key,
    required this.logoUrl,
    required this.teamName,
    this.size = 24,
  });

  final String? logoUrl;
  final String teamName;
  final double size;

  @override
  Widget build(BuildContext context) {
    final url = logoUrl?.trim();
    if (url == null || url.isEmpty) {
      return _fallbackAvatar();
    }

    if (url.startsWith('http://') || url.startsWith('https://')) {
      return Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => _fallbackAvatar(),
      );
    }

    return Image.asset(
      url,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => _fallbackAvatar(),
    );
  }

  Widget _fallbackAvatar() {
    final initial = teamName.trim().isNotEmpty
        ? teamName.trim()[0].toUpperCase()
        : '?';
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.indigo.shade50,
      child: Text(
        initial,
        style: TextStyle(
          fontSize: size * 0.42,
          fontWeight: FontWeight.bold,
          color: Colors.indigo.shade900,
        ),
      ),
    );
  }
}
