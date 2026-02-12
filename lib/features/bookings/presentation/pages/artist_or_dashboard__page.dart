import 'package:flutter/material.dart';
import 'package:mixart_front/core/widgets/buttons/fancy_button.dart';

class ArtistOrDashboardPage extends StatelessWidget {
  const ArtistOrDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          spacing: 20,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FancyButton(
              onTap: () => Navigator.pushNamed(context, '/contractor-form'),
              label: "Sou Contratante",
            ),
            FancyButton(
              onTap: () => Navigator.pushNamed(context, '/artist-dashboard'),
              label: "Sou Artista",
            ),
          ],
        ),
      ),
    );
  }
}
