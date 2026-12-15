import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../services/app_dependencies.dart';
import '../state/library_store.dart';
import '../theme/app_spacing.dart';
import '../theme/app_strings.dart';
import '../theme/app_theme.dart';
import 'catalog_screen.dart';
import 'collection_screen.dart';
import 'book_detail_screen.dart';

class LibraryApp extends StatefulWidget {
  const LibraryApp({required this.dependencies, super.key});

  final AppDependencies dependencies;

  @override
  State<LibraryApp> createState() => _LibraryAppState();
}

class _LibraryAppState extends State<LibraryApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  Widget build(BuildContext context) => LibraryStore(
    dependencies: widget.dependencies,
    child: MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: LibraryShell(
        themeMode: _themeMode,
        onToggleTheme: () => setState(() {
          _themeMode = _themeMode == ThemeMode.light
              ? ThemeMode.dark
              : ThemeMode.light;
        }),
      ),
    ),
  );
}

class LibraryShell extends StatefulWidget {
  const LibraryShell({
    required this.themeMode,
    required this.onToggleTheme,
    super.key,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  State<LibraryShell> createState() => _LibraryShellState();
}

class _LibraryShellState extends State<LibraryShell> {
  int _selectedDestination = 0;
  int _collectionTab = 0;

  @override
  Widget build(BuildContext context) {
    final store = LibraryStore.of(context);
    final activeIndex = _selectedDestination == 0 ? 0 : 1;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        titleSpacing: AppSpacing.md,
        title: Row(
          children: <Widget>[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(AppSpacing.controlRadius),
              ),
              child: Icon(
                Icons.local_library_rounded,
                color: Theme.of(context).colorScheme.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  AppStrings.appName,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  AppStrings.institutionLabel,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 9,
                    letterSpacing: 1.1,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: <Widget>[
          IconButton(
            tooltip: widget.themeMode == ThemeMode.light
                ? AppStrings.themeDark
                : AppStrings.themeLight,
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.themeMode == ThemeMode.light
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: IconButton(
              tooltip: AppStrings.loans,
              onPressed: () => setState(() {
                _selectedDestination = 1;
                _collectionTab = 0;
              }),
              icon: Badge(
                isLabelVisible: store.activeLoanCount > 0,
                label: Text('${store.activeLoanCount}'),
                child: const Icon(Icons.assignment_outlined),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: screenWidth > AppSpacing.maxContentWidth + 80
                ? AppSpacing.maxContentWidth
                : double.infinity,
          ),
          child: IndexedStack(
            index: activeIndex,
            children: <Widget>[
              CatalogScreen(onOpenBook: _openCatalogBook),
              CollectionScreen(
                initialTab: _collectionTab,
                onTabChanged: (index) => setState(() {
                  _collectionTab = index;
                  _selectedDestination = index + 1;
                }),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedDestination,
        onDestinationSelected: (index) => setState(() {
          _selectedDestination = index;
          if (index > 0) _collectionTab = index - 1;
        }),
        destinations: <NavigationDestination>[
          const NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: AppStrings.catalog,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: store.activeLoanCount > 0,
              label: Text('${store.activeLoanCount}'),
              child: const Icon(Icons.menu_book_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: store.activeLoanCount > 0,
              label: Text('${store.activeLoanCount}'),
              child: const Icon(Icons.menu_book_rounded),
            ),
            label: AppStrings.loans,
          ),
          const NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: AppStrings.favorites,
          ),
        ],
      ),
    );
  }

  void _openCatalogBook(Book book) {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => BookDetailScreen(
          book: book,
          heroTag: 'book-cover-${book.id}-catalog',
        ),
      ),
    );
  }
}
