import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../state/library_store.dart';
import '../theme/app_spacing.dart';
import '../theme/app_strings.dart';
import '../widgets/book_cover.dart';
import '../widgets/status_pill.dart';
import 'loan_form_screen.dart';

class BookDetailScreen extends StatelessWidget {
  const BookDetailScreen({
    required this.book,
    required this.heroTag,
    super.key,
  });

  final Book book;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    final store = LibraryStore.of(context);
    final currentBook =
        store.books.where((item) => item.id == book.id).firstOrNull ?? book;
    final favorite = store.isFavorite(currentBook);
    final media = MediaQuery.sizeOf(context);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.detail)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.maxContentWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.xl,
              ),
              children: <Widget>[
                Center(
                  child: GestureDetector(
                    onDoubleTap: () {
                      store.toggleFavorite(currentBook);
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(
                            content: Text(
                              favorite
                                  ? AppStrings.favoriteRemovedTitle(
                                      currentBook.title,
                                    )
                                  : AppStrings.favoriteAdded(currentBook.title),
                            ),
                          ),
                        );
                    },
                    child: Hero(
                      tag: heroTag,
                      child: BookCover(
                        book: currentBook,
                        width: (media.width * 0.48).clamp(164, 228),
                        height: (media.width * 0.68).clamp(230, 320),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Center(
                  child: Text(
                    AppStrings.doubleTapFavorite,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).colorScheme.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(
                        AppSpacing.pillRadius,
                      ),
                    ),
                    child: Text(
                      currentBook.category,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  currentBook.title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  currentBook.author,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          AppStrings.bookInformation,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _InfoRow(
                          label: AppStrings.publisher,
                          value: currentBook.publisher ?? AppStrings.unknown,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        _InfoRow(
                          label: AppStrings.publicationYear,
                          value:
                              currentBook.publishYear?.toString() ??
                              AppStrings.unknown,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        StatusPill(
                          label: currentBook.isAvailable
                              ? AppStrings.remainingCopies(
                                  currentBook.availableCopies,
                                )
                              : AppStrings.unavailable,
                          isPositive: currentBook.isAvailable,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          currentBook.description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: currentBook.isAvailable
                        ? () => Navigator.of(context).push<bool>(
                            MaterialPageRoute<bool>(
                              builder: (_) => LoanFormScreen(book: currentBook),
                            ),
                          )
                        : null,
                    icon: const Icon(Icons.library_add_check_rounded),
                    label: Text(
                      currentBook.isAvailable
                          ? AppStrings.borrow
                          : AppStrings.unavailable,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: TextButton.icon(
                    onPressed: () => store.toggleFavorite(currentBook),
                    icon: Icon(
                      favorite
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                    ),
                    label: Text(
                      favorite
                          ? AppStrings.removeFavorite
                          : AppStrings.saveToFavorites,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Row(
    children: <Widget>[
      Expanded(
        child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
      ),
      const SizedBox(width: AppSpacing.sm),
      Expanded(
        child: Text(
          value,
          textAlign: TextAlign.end,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
}
