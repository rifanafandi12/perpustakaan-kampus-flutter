import '../models/book.dart';

abstract final class LocalLibraryData {
  static const books = <Book>[
    Book(
      id: 'local-laskar-pelangi',
      title: 'Laskar Pelangi',
      author: 'Andrea Hirata',
      category: 'Fiksi',
      description:
          'Kisah sepuluh anak di Belitung yang tumbuh bersama mimpi, persahabatan, dan semangat belajar.',
      publisher: 'Bentang Pustaka',
      publishYear: 2005,
      availableCopies: 3,
    ),
    Book(
      id: 'local-bumi-manusia',
      title: 'Bumi Manusia',
      author: 'Pramoedya Ananta Toer',
      category: 'Sejarah',
      description:
          'Novel tentang kehidupan, pendidikan, dan perubahan sosial di Hindia Belanda pada awal abad ke-20.',
      publisher: 'Hasta Mitra',
      publishYear: 1980,
      availableCopies: 2,
    ),
    Book(
      id: 'local-sapiens',
      title: 'Sapiens: Riwayat Singkat Umat Manusia',
      author: 'Yuval Noah Harari',
      category: 'Sains',
      description:
          'Tinjauan tentang perjalanan manusia dari masa awal hingga masyarakat modern.',
      publisher: 'Kepustakaan Populer Gramedia',
      publishYear: 2011,
      availableCopies: 1,
    ),
    Book(
      id: 'local-atomic-habits',
      title: 'Atomic Habits',
      author: 'James Clear',
      category: 'Pengembangan diri',
      description:
          'Panduan membangun kebiasaan baik melalui perubahan kecil yang dilakukan secara konsisten.',
      publisher: 'Avery',
      publishYear: 2018,
      availableCopies: 4,
    ),
    Book(
      id: 'local-filosofi-teras',
      title: 'Filosofi Teras',
      author: 'Henry Manampiring',
      category: 'Filsafat',
      description:
          'Pengantar filsafat Stoa dan penerapannya untuk menghadapi keseharian dengan lebih jernih.',
      publisher: 'Kompas',
      publishYear: 2018,
      availableCopies: 2,
    ),
    Book(
      id: 'local-laut-bercerita',
      title: 'Laut Bercerita',
      author: 'Leila S. Chudori',
      category: 'Fiksi',
      description:
          'Novel tentang persahabatan, keluarga, dan ingatan di tengah pergolakan sejarah Indonesia.',
      publisher: 'Kepustakaan Populer Gramedia',
      publishYear: 2017,
      availableCopies: 2,
    ),
    Book(
      id: 'local-algorithms-to-live-by',
      title: 'Algorithms to Live By',
      author: 'Brian Christian dan Tom Griffiths',
      category: 'Teknologi',
      description:
          'Gagasan ilmu komputer yang membantu memahami pilihan dan keputusan sehari-hari.',
      publisher: 'Henry Holt and Co.',
      publishYear: 2016,
      availableCopies: 1,
    ),
    Book(
      id: 'local-sejarah-dunia',
      title: 'Sejarah Dunia yang Disembunyikan',
      author: 'Jonathan Black',
      category: 'Sejarah',
      description:
          'Kumpulan sudut pandang tentang tokoh, gagasan, dan peristiwa dalam sejarah dunia.',
      publisher: 'Alvabet',
      publishYear: 2007,
      availableCopies: 2,
    ),
  ];
}
