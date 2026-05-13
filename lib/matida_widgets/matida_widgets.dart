import 'package:flutter/material.dart';
import 'matida_theme.dart';

class MatidaCodeBlock extends StatelessWidget {
  final String matidaCode;
  const MatidaCodeBlock({super.key, required this.matidaCode});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E2E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Text(
          matidaCode,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 13,
            color: Color(0xFFCDD6F4),
            height: 1.6,
          ),
        ),
      ),
    );
  }
}

class MatidaBadge extends StatelessWidget {
  final String matidaLabel;
  final Color matidaCouleur;

  const MatidaBadge({
    super.key,
    required this.matidaLabel,
    required this.matidaCouleur,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: matidaCouleur.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: matidaCouleur.withOpacity(0.4)),
      ),
      child: Text(
        matidaLabel,
        style: TextStyle(
          color: matidaCouleur,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class MatidaSectionTitre extends StatelessWidget {
  final String matidaTitre;
  final IconData matidaIcone;
  final Color matidaCouleur;

  const MatidaSectionTitre({
    super.key,
    required this.matidaTitre,
    required this.matidaIcone,
    required this.matidaCouleur,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Row(
        children: [
          Icon(matidaIcone, color: matidaCouleur, size: 20),
          const SizedBox(width: 8),
          Text(
            matidaTitre,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: matidaCouleur,
            ),
          ),
        ],
      ),
    );
  }
}

class MatidaInfoCard extends StatelessWidget {
  final String matidaTitre;
  final String matidaContenu;
  final Color matidaCouleur;
  final IconData matidaIcone;

  const MatidaInfoCard({
    super.key,
    required this.matidaTitre,
    required this.matidaContenu,
    required this.matidaCouleur,
    required this.matidaIcone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: matidaCouleur.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: matidaCouleur.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(matidaIcone, color: matidaCouleur, size: 18),
              const SizedBox(width: 8),
              Text(
                matidaTitre,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: matidaCouleur,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            matidaContenu,
            style: const TextStyle(
              fontSize: 13,
              color: MatidaColors.matidaTexte,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class MatidaDivider extends StatelessWidget {
  const MatidaDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Divider(color: Color(0xFFE0E0E0)),
    );
  }
}
