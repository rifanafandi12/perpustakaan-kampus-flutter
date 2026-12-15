import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class BookCover extends StatelessWidget {
  const BookCover({
    required this.book,
    this.width = 84,
    this.height = 120,
    super.key,
  });

  final Book book;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = _coverColors(book.category);
    final fallback = _FallbackCover(book: book, colors: colors);
    final imageUrl = book.coverUrl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppSpacing.xs),
      child: SizedBox(
        width: width,
        height: height,
        child: imageUrl == null
            ? fallback
            : Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => fallback,
                loadingBuilder: (context, child, progress) => progress == null
                    ? child
                    : ColoredBox(
                        color: colors.first,
                        child: Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.last,
                            ),
                          ),
                        ),
                      ),
              ),
      ),
    );
  }

  static List<Color> _coverColors(String category) {
    switch (category.toLowerCase()) {
      case 'sejarah':
        return const <Color>[Color(0xFF704D3A), Color(0xFFC98A1B)];
      case 'sains':
      case 'teknologi':
        return const <Color>[Color(0xFF17365D), Color(0xFF557AA8)];
      case 'filsafat':
        return const <Color>[Color(0xFF45514A), Color(0xFFA18B59)];
      case 'fiksi':
        return const <Color>[Color(0xFF594268), Color(0xFFB07B86)];
      default:
        return const <Color>[Color(0xFF355F63), Color(0xFF80A899)];
    }
  }
}

class _FallbackCover extends StatelessWidget {
  const _FallbackCover({required this.book, required this.colors});

  final Book book;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    const textColor = Colors.white;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          Positioned(
            right: -18,
            top: -18,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.16),
                  width: 1.5,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Icon(
                  Icons.menu_book_rounded,
                  color: AppColors.darkAmber,
                  size: 18,
                ),
                Text(
                  book.title,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: textColor,
                    fontSize: 10,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 4,
              color: Colors.black.withValues(alpha: 0.12),
            ),
          ),
        ],
      ),
    );
  }
}
