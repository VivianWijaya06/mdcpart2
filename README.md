# Refleksi
Pada aplikasi shopping MDC CookPedia ini, saya menyusun sistem navigasinya menggunakan named routes yang didefinisikan di dalam MaterialApp. Setiap halaman memiliki nama route masing-masing, seperti Home, Cart, About, dan Product Detail. Untuk berpindah halaman, saya menggunakan Navigator.pushNamed(), sedangkan untuk mengirimkan data seperti product.id, saya memanfaatkan parameter arguments

Dalam implementasi deep linking, saya menggunakan package app_links karena package uni_links sudah tidak direkomendasikan (discontinued). Dengan app_links, aplikasi bisa langsung membuka halaman produk melalui tautan (link), baik saat aplikasi baru dibuka maupun ketika sudah berjalan di background.

Untuk navigasi utama, saya menggunakan GlobalKey<NavigatorState> agar bisa melakukan navigasi dari mana saja di dalam aplikasi. Saat menerima tautan, aplikasi akan membaca URI, mengambil product ID, lalu membuka halaman Product Detail menggunakan Navigator.pushNamed().

Tantangan utama yang saya hadapi selama pengerjaan tugas ini yaitu munculnya masalah pada Gradle. Folder MDC yang saya gunakan ternyata masih menggunakan Gradle versi lama yang sudah tidak kompatibel dengan Flutter versi terbaru. Sehingga hal ini menyebabkan, aplikasi tidak bisa dijalankan dan muncul berbagai macam error saat proses build.
Untuk mengatasi hal tersebut, saya berencana membuat sebuah project Flutter baru yang sudah menggunakan Gradle dan Android embedding versi terbaru. Setelah itu, saya memindahkan semua file penting dari folder projek lama ke folder projek baru, seperti folder lib, file pubspec.yaml, serta resource lain yang dibutuhkan. Sehingga dengan cara ini, aplikasi saya bisa berjalan normal tanpa perlu menyesuaikan konfigurasi lama yang sudah deprecated.

Selain tantangan dalam masalah Gradle, saya juga menghadapi beberapa tantangan lain seperti mengatur state navigasi saat menggunakan deep link. Ketika aplikasi dibuka lewat deep link, terkadang state navigasi belum siap sehingga link tidak langsung terbaca. Solusinya, saya menggunakan dua pendekatan:

•	getInitialLink() untuk menangani deep link ketika aplikasi baru pertama kali dibuka.

•	uriLinkStream untuk menangani deep link ketika aplikasi sudah berjalan.

Saya juga menambahkan sedikit delay agar navigasi berjalan setelah widget selesai diinisialisasi.

Saya juga menambahkan penanganan untuk tautan tidak valid atau ID produk yang salah dengan menggunakan try-catch dan tampilan pesan error, supaya pengguna bisa kembali ke halaman utama dengan aman.

Fitur deep linking ini akan membuat aplikasi menjadi jauh lebih praktis dan efisien. Pengguna bisa langsung membuka halaman produk tertentu hanya dengan mengklik tautan, tanpa perlu mencari manual di dalam aplikasi tersebut. Selain itu, tautan ini juga bisa dibagikan lewat media sosial atau pesan chat, sehingga pengguna lain bisa langsung membuka halaman produk yang sama dengan mudah.

Dari sisi visibilitas, deep linking membantu aplikasi agar lebih mudah ditemukan dan dihubungkan dengan berbagai platform digital lainnya. Aplikasi bisa muncul di hasil pencarian dengan tautan langsung ke produk tertentu, dan juga terhubung dengan fitur Android seperti App Links agar pengguna bisa membuka halaman yang diinginkan dengan lebih cepat.

Jika aplikasi ini nantinya akan dipublikasikan, saya berencana menambahkan fitur “Produk Favorit” dengan tampilan yang sederhana namun bermanfaat. Fitur ini bertujuan agar pengguna bisa menyimpan produk yang mereka sukai atau sering dipesan, sehingga lebih mudah diakses kembali tanpa perlu mencarinya secara manual.

Alasan saya ingin menambahkan fitur ini adalah:

a. Pengguna bisa menandai (bookmark) makanan atau produk yang sering mereka pesan.

b. Pengguna dapat mengakses produk favorit dengan cepat, tanpa harus mencari satu per satu di halaman utama.

Rencana pengembangannya sebagai berikut:

a. Menambahkan ikon hati (favorite button) di setiap product card. Jika tombol tersebut ditekan, produk akan otomatis tersimpan ke dalam daftar produk favorit.

b. Menambahkan halaman “Favorit” di bagian bottom navigation, agar pengguna bisa melihat semua produk yang telah mereka simpan.

c. Memberikan opsi bagi pengguna untuk menghapus produk dari daftar favorit jika mereka sudah tidak tertarik lagi.

Dengan adanya fitur ini, pengalaman pengguna akan menjadi lebih personal dan efisien. Pengguna dapat mengelola produk yang mereka sukai dengan mudah, sehingga membuat aplikasi terasa lebih menarik dan nyaman digunakan sehari-hari.
