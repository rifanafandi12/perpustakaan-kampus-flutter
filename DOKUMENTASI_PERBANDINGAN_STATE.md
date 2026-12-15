# Perbandingan Pengelolaan State

Dokumen ini membandingkan central store yang dipakai Ruang Baca dengan lifting state up dan BLoC. Contoh dan dampak yang dibahas merujuk pada kode proyek ini.

| Kriteria | Central store `InheritedWidget` | Lifting state up | BLoC |
|---|---|---|---|
| Widget yang ikut berubah saat lokasi state dipindah | Controller tetap berada pada `LibraryStore`. Hanya widget yang membaca inherited scope menerima notifikasi. `LibraryStoreState._publish` menaikkan versi dan `_LibraryScope.updateShouldNotify` membandingkannya. Contoh pembaca store: `LibraryShell`, `CatalogScreen`, `CollectionScreen`, dan `BookDetailScreen`. | State dipindah ke leluhur bersama. Leluhur dan subtree yang memakai nilainya dibangun ulang. Saat katalog, favorit, dan pinjaman berjauhan, nilai serta callback harus diteruskan melalui widget perantara. | Tidak memerlukan leluhur widget bersama. Hanya builder atau listener yang mendengar state terkait yang bereaksi; selector dapat membatasi cakupan pembaruan. |
| Risiko duplikasi kode | Rendah untuk data bersama. Logika katalog, favorit, dan pinjaman berada pada satu store. | Sedang. Nilai dan callback yang diteruskan melalui banyak lapisan bisa berulang. Risiko bertambah jika beberapa layar menyimpan salinan state sendiri. | Rendah jika event dan state dibagi konsisten. Risiko duplikasi muncul bila event atau mapping state dibuat untuk alur yang sama. |
| Kemudahan pemeliharaan | Sederhana untuk aplikasi tugas berukuran kecil. Jika bertambah besar, store perlu dipisah berdasarkan domain. | Mudah untuk sedikit widget yang berdekatan, lalu semakin sulit ketika banyak fitur berbagi state. | Cocok untuk banyak fitur dan tim yang membutuhkan alur perubahan terstruktur, tetapi menambah konsep dan aturan yang harus dipelihara. |
| Testability | Service diinjeksi lewat `AppDependencies`; widget test memakai service palsu. Model dan validator diuji terpisah. | Widget bisa menerima nilai dan callback langsung, tetapi pengujian sering perlu menyiapkan leluhur yang mengelola state. | Event dan state dapat diuji terpisah; pengujian widget perlu menyediakan bloc atau provider palsu. |
| Kompleksitas kode | Sedang-rendah. Perlu `StatefulWidget`, inherited scope, dan nomor versi; tidak memerlukan paket state tambahan. | Rendah pada contoh kecil, meningkat saat parameter dan callback merambat melewati banyak widget. | Lebih tinggi untuk prototipe ini karena perlu event, state, bloc, dan pengelolaan stream. |
| Skala tim | Sesuai untuk prototipe dan tim kecil. Kontrak store perlu dijaga agar tidak menjadi monolitik. | Sesuai untuk state lokal dan komponen yang berdekatan, kurang nyaman sebagai mekanisme global lintas fitur. | Sesuai untuk banyak fitur dan tim yang membutuhkan konvensi event serta state bersama. |

## Alasan memilih central store

State bersama aplikasi ini terbatas pada katalog, favorit, dan pinjaman. `LibraryStore.of(context)` membaca controller melalui `dependOnInheritedWidgetOfExactType`. Setiap perubahan menaikkan nomor versi, sehingga `updateShouldNotify` dapat mendeteksi perubahan walaupun controller state tetap sama.

Layanan dipisahkan melalui `CatalogService`, `LoanRequestService`, dan `LoanStoreService`. Karena itu, layanan Open Library, POST simulasi, dan Firestore dapat diganti service palsu dalam tes. Jika aplikasi berkembang, store dapat dipisah menjadi state katalog dan state pinjaman agar perubahan tidak membangun ulang fitur yang tidak terkait.
