import 'package:material_ui/material_ui.dart';

import '../models/book.dart';
import '../models/catalog_result.dart';
import '../models/loan.dart';
import '../models/loan_submission_result.dart';
import '../services/app_dependencies.dart';
import '../services/local_library_data.dart';

class LibraryStore extends StatefulWidget {
  const LibraryStore({
    required this.dependencies,
    required this.child,
    super.key,
  });

  final AppDependencies dependencies;
  final Widget child;

  static LibraryStoreState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_LibraryScope>();
    assert(scope != null, 'LibraryStore.of dipanggil di luar LibraryStore.');
    return scope!.state;
  }

  @override
  State<LibraryStore> createState() => LibraryStoreState();
}

class LibraryStoreState extends State<LibraryStore> {
  List<Book> _books = const <Book>[];
  List<Book> _favorites = const <Book>[];
  List<Loan> _loans = const <Loan>[];
  bool _isLoading = true;
  bool _isLocalCatalog = false;
  String? _catalogMessage;
  String? _catalogError;
  int _version = 0;
  int _requestId = 0;

  List<Book> get books => List<Book>.unmodifiable(_books);
  List<Book> get favorites => List<Book>.unmodifiable(_favorites);
  List<Loan> get loans => List<Loan>.unmodifiable(_loans);
  List<Loan> get activeLoans =>
      _loans.where((loan) => loan.isActive).toList(growable: false);
  bool get isLoading => _isLoading;
  bool get isLocalCatalog => _isLocalCatalog;
  String? get catalogMessage => _catalogMessage;
  String? get catalogError => _catalogError;
  bool get hasCloudStorage =>
      widget.dependencies.loanStoreService.isCloudBacked;
  int get activeLoanCount => activeLoans.length;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    try {
      _loans = await widget.dependencies.loanStoreService.fetchLoans();
    } on Object {
      _loans = const <Loan>[];
    }
    await refreshCatalog();
  }

  Future<void> refreshCatalog([String query = '']) async {
    final requestId = ++_requestId;
    _isLoading = true;
    _catalogError = null;
    _publish();
    try {
      final CatalogResult result = await widget.dependencies.catalogService
          .fetchBooks(query);
      if (!mounted || requestId != _requestId) return;
      _books = result.books;
      _isLocalCatalog = result.isLocal;
      _catalogMessage = result.message;
      _isLoading = false;
      _catalogError = null;
    } on Object {
      if (!mounted || requestId != _requestId) return;
      _books = LocalLibraryData.books;
      _isLocalCatalog = true;
      _catalogMessage = null;
      _catalogError = 'Katalog gagal dimuat. Periksa koneksi lalu coba lagi.';
      _isLoading = false;
    }
    _publish();
  }

  bool isFavorite(Book book) => _favorites.any((item) => item.id == book.id);

  void toggleFavorite(Book book) {
    if (isFavorite(book)) {
      _favorites = _favorites.where((item) => item.id != book.id).toList();
    } else {
      _favorites = <Book>[..._favorites, book];
    }
    _publish();
  }

  Future<LoanSubmissionResult> submitLoan(Loan loan) async {
    var requestAccepted = false;
    var cloudSaved = false;
    try {
      await widget.dependencies.loanRequestService.submit(loan);
      requestAccepted = true;
    } on Object {
      requestAccepted = false;
    }
    try {
      await widget.dependencies.loanStoreService.saveLoan(loan);
      cloudSaved = widget.dependencies.loanStoreService.isCloudBacked;
    } on Object {
      cloudSaved = false;
    }

    _loans = <Loan>[loan, ..._loans.where((item) => item.id != loan.id)];
    _books = _books
        .map((book) {
          if (book.id != loan.book.id || !book.isAvailable) return book;
          return book.copyWith(availableCopies: book.availableCopies - 1);
        })
        .toList(growable: false);
    _publish();
    return LoanSubmissionResult(
      requestAccepted: requestAccepted,
      cloudSaved: cloudSaved,
    );
  }

  Future<void> returnLoan(Loan loan) async {
    try {
      await widget.dependencies.loanStoreService.updateStatus(
        loan.id,
        Loan.returnedStatus,
      );
    } on Object {
      // Status pada sesi lokal tetap diperbarui ketika jaringan tidak tersedia.
    }
    _loans = _loans
        .map(
          (item) =>
              item.id == loan.id ? item.withStatus(Loan.returnedStatus) : item,
        )
        .toList(growable: false);
    _books = _books
        .map((book) {
          if (book.id != loan.book.id) return book;
          return book.copyWith(availableCopies: book.availableCopies + 1);
        })
        .toList(growable: false);
    _publish();
  }

  Future<void> undoReturn(Loan loan) async {
    try {
      await widget.dependencies.loanStoreService.updateStatus(
        loan.id,
        Loan.activeStatus,
      );
    } on Object {
      // Status pada sesi lokal tetap dipulihkan ketika jaringan tidak tersedia.
    }
    _loans = _loans
        .map(
          (item) =>
              item.id == loan.id ? item.withStatus(Loan.activeStatus) : item,
        )
        .toList(growable: false);
    _books = _books
        .map((book) {
          if (book.id != loan.book.id || book.availableCopies == 0) return book;
          return book.copyWith(availableCopies: book.availableCopies - 1);
        })
        .toList(growable: false);
    _publish();
  }

  void removeFavorite(Book book) {
    _favorites = _favorites.where((item) => item.id != book.id).toList();
    _publish();
  }

  void restoreFavorite(Book book) {
    if (!isFavorite(book)) _favorites = <Book>[..._favorites, book];
    _publish();
  }

  void _publish() {
    if (!mounted) return;
    setState(() => _version++);
  }

  @override
  Widget build(BuildContext context) =>
      _LibraryScope(state: this, version: _version, child: widget.child);
}

class _LibraryScope extends InheritedWidget {
  const _LibraryScope({
    required this.state,
    required this.version,
    required super.child,
  });

  final LibraryStoreState state;
  final int version;

  @override
  bool updateShouldNotify(_LibraryScope oldWidget) =>
      version != oldWidget.version;
}
