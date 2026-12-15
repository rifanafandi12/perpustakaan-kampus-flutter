import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../state/library_store.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_strings.dart';
import '../widgets/book_cover.dart';
import '../widgets/book_tile.dart';
import '../widgets/empty_state.dart';
import '../widgets/status_pill.dart';
import 'book_detail_screen.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({
    required this.initialTab,
    required this.onTabChanged,
    super.key,
  });

  final int initialTab;
  final ValueChanged<int> onTabChanged;

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 2,
      vsync: this,
      initialIndex: widget.initialTab,
    );
    _tabController.addListener(_syncSelectedTab);
  }

  void _syncSelectedTab() {
    if (!_tabController.indexIsChanging &&
        _tabController.index != widget.initialTab) {
      widget.onTabChanged(_tabController.index);
    }
  }

  @override
  void didUpdateWidget(covariant CollectionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialTab != widget.initialTab &&
        _tabController.index != widget.initialTab) {
      _tabController.animateTo(widget.initialTab);
    }
  }

  @override
  void dispose() {
    _tabController.removeListener(_syncSelectedTab);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = LibraryStore.of(context);
    return Column(
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.md,
            AppSpacing.md,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppStrings.collection,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                store.hasCloudStorage
                    ? AppStrings.cloudConnected
                    : AppStrings.localSession,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.md),
              TabBar(
                controller: _tabController,
                onTap: widget.onTabChanged,
                tabs: const <Widget>[
                  Tab(
                    text: AppStrings.loans,
                    icon: Icon(Icons.menu_book_outlined),
                  ),
                  Tab(
                    text: AppStrings.favorites,
                    icon: Icon(Icons.bookmark_border_rounded),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: <Widget>[
              _LoanList(onOpenBook: _openLoanBook),
              _FavoriteList(onOpenBook: _openFavoriteBook),
            ],
          ),
        ),
      ],
    );
  }

  void _openLoanBook(Book book) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) =>
            BookDetailScreen(book: book, heroTag: 'book-cover-${book.id}-loan'),
      ),
    );
  }

  void _openFavoriteBook(Book book) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => BookDetailScreen(
          book: book,
          heroTag: 'book-cover-${book.id}-favorites',
        ),
      ),
    );
  }
}

class _LoanList extends StatelessWidget {
  const _LoanList({required this.onOpenBook});

  final ValueChanged<Book> onOpenBook;

  @override
  Widget build(BuildContext context) {
    final store = LibraryStore.of(context);
    final loans = store.activeLoans;
    if (loans.isEmpty) {
      return const EmptyState(
        icon: Icons.menu_book_outlined,
        title: AppStrings.noLoansTitle,
        message: AppStrings.noLoansBody,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: loans.length,
      itemBuilder: (context, index) {
        final loan = loans[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Dismissible(
            key: ValueKey<String>('loan-${loan.id}'),
            direction: DismissDirection.endToStart,
            background: const SizedBox.shrink(),
            secondaryBackground: _DismissBackground(
              icon: Icons.assignment_return_rounded,
              label: AppStrings.returnBook,
              color: AppColors.success,
              alignment: Alignment.centerRight,
            ),
            confirmDismiss: (_) => showDialog<bool>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: const Text(AppStrings.returnBook),
                content: Text(
                  '${AppStrings.returnConfirmation}\n${loan.book.title}',
                ),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => Navigator.of(dialogContext).pop(false),
                    child: const Text(AppStrings.cancel),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(dialogContext).pop(true),
                    child: const Text(AppStrings.returnBook),
                  ),
                ],
              ),
            ),
            onDismissed: (_) async {
              await store.returnLoan(loan);
              if (!context.mounted) return;
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: const Text(AppStrings.returned),
                    action: SnackBarAction(
                      label: AppStrings.undo,
                      onPressed: () => store.undoReturn(loan),
                    ),
                  ),
                );
            },
            child: Card(
              child: InkWell(
                onTap: () => onOpenBook(loan.book),
                borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: <Widget>[
                      BookCover(book: loan.book, width: 68, height: 96),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              loan.book.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              loan.book.author,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              AppStrings.dueDate(_formatDate(loan.dueAt)),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColors.ink,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            StatusPill(
                              label: AppStrings.borrowed,
                              isPositive: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatDate(DateTime value) =>
      '${value.day.toString().padLeft(2, '0')}-${value.month.toString().padLeft(2, '0')}-${value.year}';
}

class _FavoriteList extends StatelessWidget {
  const _FavoriteList({required this.onOpenBook});

  final ValueChanged<Book> onOpenBook;

  @override
  Widget build(BuildContext context) {
    final store = LibraryStore.of(context);
    final favorites = store.favorites;
    if (favorites.isEmpty) {
      return const EmptyState(
        icon: Icons.bookmark_border_rounded,
        title: AppStrings.noFavoritesTitle,
        message: AppStrings.noFavoritesBody,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final book = favorites[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Dismissible(
            key: ValueKey<String>('favorite-${book.id}'),
            direction: DismissDirection.endToStart,
            background: const SizedBox.shrink(),
            secondaryBackground: _DismissBackground(
              icon: Icons.bookmark_remove_rounded,
              label: AppStrings.removeFavorite,
              color: AppColors.error,
              alignment: Alignment.centerRight,
            ),
            onDismissed: (_) {
              store.removeFavorite(book);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: const Text(AppStrings.favoriteRemoved),
                    action: SnackBarAction(
                      label: AppStrings.undo,
                      onPressed: () => store.restoreFavorite(book),
                    ),
                  ),
                );
            },
            child: BookTile(
              book: book,
              heroTag: 'book-cover-${book.id}-favorites',
              onTap: () => onOpenBook(book),
              onFavorite: () => store.removeFavorite(book),
              isFavorite: true,
            ),
          ),
        );
      },
    );
  }
}

class _DismissBackground extends StatelessWidget {
  const _DismissBackground({
    required this.icon,
    required this.label,
    required this.color,
    required this.alignment,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: AppSpacing.sm),
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
    ),
    alignment: alignment,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Icon(icon, color: color),
        const SizedBox(height: AppSpacing.xxs),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: color),
        ),
      ],
    ),
  );
}
