import '../utils/text_sanitizer.dart';
import '../theme/app_strings.dart';

class Book {
  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.description,
    this.publisher,
    this.publishYear,
    this.coverUrl,
    this.availableCopies = 1,
  });

  final String id;
  final String title;
  final String author;
  final String category;
  final String description;
  final String? publisher;
  final int? publishYear;
  final String? coverUrl;
  final int availableCopies;

  bool get isAvailable => availableCopies > 0;

  Book copyWith({int? availableCopies}) => Book(
    id: id,
    title: title,
    author: author,
    category: category,
    description: description,
    publisher: publisher,
    publishYear: publishYear,
    coverUrl: coverUrl,
    availableCopies: availableCopies ?? this.availableCopies,
  );

  factory Book.fromJson(Map<String, dynamic> json) {
    final coverId = _asInt(json['cover_i'] ?? json['coverId']);
    final rawCover = json['coverUrl']?.toString();
    final rawPublishYear = json['first_publish_year'] ?? json['publishYear'];
    final authorValue = json['author_name'] ?? json['author'];
    final authors = authorValue is List ? authorValue : [authorValue];
    final subjects = json['subject'] is List
        ? json['subject'] as List
        : const [];
    final descriptionValue = json['description'];
    final publishers = json['publisher'] is List
        ? json['publisher'] as List
        : <Object?>[json['publisher']];
    final rawDescription = descriptionValue is Map
        ? descriptionValue['value']?.toString()
        : descriptionValue?.toString();

    return Book(
      id: sanitizePlainText(
        json['id']?.toString() ?? json['key']?.toString() ?? 'local-book',
      ),
      title: sanitizePlainText(
        json['title']?.toString() ?? AppStrings.unknownTitle,
      ),
      author: sanitizePlainText(
        authors
                .whereType<Object>()
                .map((value) => value.toString())
                .firstOrNull ??
            AppStrings.unknownAuthor,
      ),
      category: sanitizePlainText(
        json['category']?.toString() ?? _categoryFor(subjects),
      ),
      description: sanitizePlainText(
        (rawDescription == null || rawDescription.isEmpty)
            ? AppStrings.missingDescription
            : rawDescription,
      ),
      publisher: publishers.isEmpty || publishers.first == null
          ? null
          : sanitizePlainText(publishers.first.toString()),
      publishYear: _asInt(rawPublishYear),
      coverUrl:
          rawCover ??
          (coverId == null
              ? null
              : 'https://covers.openlibrary.org/b/id/$coverId-M.jpg'),
      availableCopies: _asInt(json['availableCopies']) ?? 1,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'title': title,
    'author': author,
    'category': category,
    'description': description,
    'publisher': publisher,
    'publishYear': publishYear,
    'coverUrl': coverUrl,
    'availableCopies': availableCopies,
  };

  static int? _asInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '');
  }

  static String _categoryFor(List subjects) {
    if (subjects.isEmpty) {
      return AppStrings.generalCategory;
    }
    final value = subjects.join(' ').toLowerCase();
    if (value.contains('sains')) {
      return 'Sains';
    }
    if (value.contains('sejarah')) {
      return 'Sejarah';
    }
    if (value.contains('fiksi')) {
      return 'Fiksi';
    }
    if (value.contains('teknologi')) {
      return 'Teknologi';
    }
    if (value.contains('filsafat')) {
      return 'Filsafat';
    }
    if (value.contains('histor') || value.contains('biograph')) {
      return 'Sejarah';
    }
    if (value.contains('science') ||
        value.contains('biology') ||
        value.contains('physics')) {
      return 'Sains';
    }
    if (value.contains('comput') ||
        value.contains('technolog') ||
        value.contains('algorithm')) {
      return 'Teknologi';
    }
    if (value.contains('philosoph')) {
      return 'Filsafat';
    }
    if (value.contains('fiction') || value.contains('novel')) {
      return 'Fiksi';
    }
    if (value.contains('education') || value.contains('textbook')) {
      return 'Pendidikan';
    }
    if (value.contains('business') || value.contains('self-help')) {
      return 'Pengembangan diri';
    }
    return AppStrings.generalCategory;
  }
}
