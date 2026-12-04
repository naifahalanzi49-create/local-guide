import 'package:flutter/material.dart';
import '../models/business.dart';

class BusinessVisual extends StatelessWidget {
  final Business business;
  const BusinessVisual({super.key, required this.business});

  static IconData symbol(String kind) {
    switch (kind) {
      case 'coffee': return Icons.local_cafe_rounded;
      case 'flower': return Icons.local_florist_rounded;
      case 'book': return Icons.menu_book_rounded;
      case 'grocery': return Icons.shopping_basket_rounded;
      case 'craft': return Icons.palette_rounded;
      case 'bakery': return Icons.bakery_dining_rounded;
      case 'repair': return Icons.build_rounded;
      default: return Icons.spa_rounded;
    }
  }

  static Color shade(String kind) {
    switch (kind) {
      case 'coffee': return const Color(0xFFB27B58);
      case 'flower': return const Color(0xFFCE7D9B);
      case 'book': return const Color(0xFF6D8BB4);
      case 'grocery': return const Color(0xFF65A584);
      case 'craft': return const Color(0xFF9D7DBB);
      case 'bakery': return const Color(0xFFD6A35B);
      case 'repair': return const Color(0xFF5D97A6);
      default: return const Color(0xFF81A9A2);
    }
  }

  @override
  Widget build(BuildContext context) {
    final fallback = ColoredBox(
      color: shade(business.icon).withValues(alpha: 0.15),
      child: Center(
        child: Icon(symbol(business.icon), size: 70, color: shade(business.icon)),
      ),
    );
    final url = business.imageUrl;
    if (url == null || url.isEmpty) return fallback;
    return Image.network(
      url,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      semanticLabel: 'Illustrative photo for ${business.name}',
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Stack(fit: StackFit.expand, children: [
          fallback,
          const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ]);
      },
      errorBuilder: (context, error, stackTrace) => fallback,
    );
  }
}
