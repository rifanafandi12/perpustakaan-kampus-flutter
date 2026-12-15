import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../state/library_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_strings.dart';
import '../utils/text_sanitizer.dart';
import '../widgets/book_tile.dart';
import '../widgets/empty_state.dart';
import '../widgets/local_data_banner.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({required this.onOpenBook, super.key});

  final ValueChanged<Book> onOpenBook;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _searchTimer;
  String _query = '';
  String _selectedCategory = 'Semua';

  @override
  void dispose() {
    _searchTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _query = sanitizePlainText(value);
    _searchTimer?.cancel();
    _searchTimer = Timer(const Duration(milliseconds: 450), () {
      if (mounted) LibraryStore.of(context).refreshCatalog(_query);
    });
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final store = LibraryStore.of(context);
    final books = store.books;
    final categories = <String>{
      'Semua',
      ...books.map((book) => book.category).where((value) => value.isNotEmpty),
    }.toList(growable: false);
    final visibleBooks = books
        .where((book) {
          final matchesCategory =
              _selectedCategory == 'Semua' ||
              book.category == _selectedCategory;
          final query = _query.toLowerCase();
          final matchesQuery =
              query.isEmpty ||
              book.title.toLowerCase().contains(query) ||
              book.author.toLowerCase().contains(query) ||
              book.category.toLowerCase().contains(query);
          return matchesCategory && matchesQuery;
        })
        .toList(growable: false);

    if (store.isLoading && books.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const CircularProgressIndicator(),
            const SizedBox(height: AppSpacing.md),
            Text(
              AppStrings.loading,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      itemCount: 4 + visibleBooks.length,
      itemBuilder: (context, index) {
        if (index == 0) return _CatalogIntro(bookCount: books.length);
        if (index == 1) return _buildSearchField();
        if (index == 2) return _buildCategories(categories);
        if (index == 3) {
          if (store.catalogError != null) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: _CatalogErrorBanner(
                message: store.catalogError!,
                onRetry: () => store.refreshCatalog(_query),
              ),
            );
          }
          if (store.isLocalCatalog) {
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: LocalDataBanner(
                onRetry: () => store.refreshCatalog(_query),
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.fromLTRB(2, 0, 2, AppSpacing.md),
            child: Row(
              children: <Widget>[
                Icon(Icons.public_rounded, size: 15, color: AppColors.success),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  AppStrings.onlineData,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          );
        }

        if (visibleBooks.isEmpty) {
          return SizedBox(
            height: 280,
            child: EmptyState(
              icon: Icons.search_off_rounded,
              title: AppStrings.noResultsTitle,
              message: AppStrings.noResultsBody,
              actionLabel: AppStrings.clearSearch,
              onAction: () {
                _searchController.clear();
                _onSearchChanged('');
                setState(() => _selectedCategory = 'Semua');
                LibraryStore.of(context).refreshCatalog();
              },
            ),
          );
        }

        final book = visibleBooks[index - 4];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: BookTile(
            book: book,
            heroTag: 'book-cover-${book.id}-catalog',
            onTap: () => widget.onOpenBook(book),
            isFavorite: store.isFavorite(book),
            onFavorite: () => store.toggleFavorite(book),
          ),
        );
      },
    );
  }

  Widget _buildSearchField() => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.md),
    child: TextField(
      controller: _searchController,
      onChanged: _onSearchChanged,
      inputFormatters: const <EmojiStripTextInputFormatter>[
        EmojiStripTextInputFormatter(),
      ],
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: AppStrings.searchHint,
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: _query.isEmpty
            ? null
            : IconButton(
                tooltip: AppStrings.clearSearch,
                onPressed: () {
                  _searchController.clear();
                  _onSearchChanged('');
                },
                icon: const Icon(Icons.close_rounded),
              ),
      ),
    ),
  );

  Widget _buildCategories(List<String> categories) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.md),
    child: SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppSpacing.xs),
        itemBuilder: (context, index) {
          final category = categories[index];
          final selected = category == _selectedCategory;
          return ChoiceChip(
            label: Text(category),
            selected: selected,
            onSelected: (_) => setState(() => _selectedCategory = category),
            showCheckmark: false,
            selectedColor: Theme.of(context).colorScheme.primary,
            backgroundColor: Theme.of(context).colorScheme.surface,
            side: BorderSide(
              color: selected
                  ? Theme.of(context).colorScheme.primary
                  : AppColors.border,
            ),
            labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: selected
                  ? Theme.of(context).colorScheme.onPrimary
                  : Theme.of(context).colorScheme.onSurface,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            ),
          );
        },
      ),
    ),
  );
}

class _CatalogIntro extends StatelessWidget {
  const _CatalogIntro({required this.bookCount});

  final int bookCount;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final titleSize = screenWidth < 380 ? 25.0 : 29.0;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Bacaan untuk langkah berikutnya.',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontSize: titleSize),
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'Jelajahi koleksi pilihan dan temukan gagasan baru.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                '$bookCount buku',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CatalogErrorBanner extends StatelessWidget {
  const _CatalogErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(AppSpacing.md),
    decoration: BoxDecoration(
      color: AppColors.error.withValues(alpha: 0.07),
      borderRadius: BorderRadius.circular(AppSpacing.controlRadius),
    ),
    child: Row(
      children: <Widget>[
        const Icon(Icons.error_outline_rounded, color: AppColors.error),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(message, style: Theme.of(context).textTheme.bodySmall),
        ),
        TextButton(onPressed: onRetry, child: const Text(AppStrings.retry)),
      ],
    ),
  );
}
