import '../models/models.dart';

/// Bank soal contoh. Tambahkan soal baru di sini —
/// struktur: kategori, pertanyaan, opsi, index jawaban benar, pembahasan.
///
/// Kategori:
///   TIU = Tes Intelegensia Umum (alogika, angka, pola)
///   TWK = Tes Wawasan Kebangsaan (Pancasila, UUD, sejarah)
///   TKP = Tes Karakteristik Pribadi (situasi kerja)
const List<Question> seedQuestions = [
  // ===================== TIU =====================
  Question(
    category: 'TIU',
    question: 'Lalu lintas : Jalan raya :: Kapal : ...',
    options: ['Pelabuhan', 'Laut', 'Nelayan', 'Jangkar'],
    answerIndex: 1,
    explanation:
        'Lalu lintas berada di atas jalan raya; kapal berada di atas laut. '
        'Hubungan objek dengan medan/wilayah operasinya.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question:
        '5, 11, 23, 47, 95, ... Angka selanjutnya adalah?',
    options: ['189', '191', '190', '188'],
    answerIndex: 1,
    explanation:
        'Pola: tiap langkah dikalikan 2 lalu ditambah 1. '
        '5×2+1=11, 11×2+1=23, 23×2+1=47, 47×2+1=95, '
        '95×2+1=191.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question:
        'Semua siswa rajin. Sebagian siswa gemar membaca. '
        'Kesimpulan yang PASTI benar adalah?',
    options: [
      'Semua yang rajin gemar membaca',
      'Beberapa yang gemar membaca adalah siswa rajin',
      'Tidak ada siswa yang tidak rajin',
      'Semua siswa gemar membaca',
    ],
    answerIndex: 1,
    explanation:
        'Kedua himpunan "siswa rajin" dan "siswa gemar membaca" sama-sama '
        'berisi siswa, jadi potongannya pasti berisi siswa yang rajin. '
        'Opsi lain tidak dapat disimpulkan dari premis.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question:
        'Sebuah ban mobil dipompa 10 menit untuk mencapai tekanan penuh. '
        'Jika 5 ban sejenis dipompa bergantian oleh satu mesin dengan '
        'kecepatan sama, berapa menit total yang dibutuhkan?',
    options: ['50 menit', '45 menit', '40 menit', '55 menit'],
    answerIndex: 0,
    explanation:
        'Tidak ada penghematan waktu karena dikerjakan bergantian oleh '
        'satu mesin: 5 × 10 = 50 menit.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: 'Buku : Halaman :: Pohon : ...',
    options: ['Daun', 'Buah', 'Batang', 'Akar'],
    answerIndex: 0,
    explanation:
        'Halaman adalah bagian terkecil penyusun buku dan jumlahnya banyak; '
        'daun adalah bagian penyusun pohon yang jumlahnya banyak. '
        'Keduanya bersifat bagian-bagian yang berulang.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question:
        'Jika A + B = 15, A − B = 5, maka nilai 2A + B adalah?',
    options: ['25', '30', '20', '35'],
    answerIndex: 0,
    explanation:
        'Menjumlahkan kedua persamaan: 2A = 20 → A = 10, '
        'maka B = 5. Jadi 2A + B = 20 + 5 = 25.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question:
        '4 orang menyelesaikan pekerjaan dalam 12 hari. '
        'Jika ingin diselesaikan dalam 6 hari, berapa orang tambahan '
        'yang dibutuhkan (kecepatan tiap orang sama)?',
    options: ['4 orang', '8 orang', '6 orang', '2 orang'],
    answerIndex: 0,
    explanation:
        'Total kerja = 4 × 12 = 48 person-hari. '
        'Untuk 6 hari: 48 ÷ 6 = 8 orang. '
        'Tambahan = 8 − 4 = 4 orang.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question:
        'Dalam sebuah rapat, 60% peserta pria dan 40% wanita. '
        'Jika 75% pria dan 50% wanita hadir tepat waktu, '
        'berapa persen seluruh peserta hadir tepat waktu?',
    options: ['65%', '60%', '70%', '55%'],
    answerIndex: 0,
    explanation:
        'Bobot: (0,60 × 0,75) + (0,40 × 0,50) = 0,45 + 0,20 = 0,65 '
        'atau 65%.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question:
        'Manakah yang berbeda dari yang lain? '
        '8, 27, 64, 100, 125',
    options: ['27', '64', '100', '125'],
    answerIndex: 2,
    explanation:
        '27 = 3³, 64 = 4³, 125 = 5³, 8 = 2³ — semuanya bilangan '
        'kubik sempurna. 100 bukan bilangan kubik.',
    difficulty: 'mudah',
  ),

  // ===================== TWK =====================
  Question(
    category: 'TWK',
    question:
        'Semboyan negara Indonesia yang tertulis pada lambang '
        'Garuda Pancasila adalah?',
    options: [
      'Bhinneka Tunggal Ika',
      'Pancasila',
      'Undang-Undang Dasar 1945',
      'Negara Kesatuan Republik Indonesia',
    ],
    answerIndex: 0,
    explanation:
        'Bhinneka Tunggal Ika berarti "berbeda-beda tetapi tetap satu" '
        'diambil dari Kakawin Sutasoma karya Mpu Tantular.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question:
        'Pancasila berdasarkan sila ke-4 berbunyi?',
    options: [
      'Kerakyatan yang dipimpin oleh hikmat kebijaksanaan dalam permusyawaratan/perwakilan',
      'Keadilan sosial bagi seluruh rakyat Indonesia',
      'Ketuhanan Yang Maha Esa',
      'Persatuan Indonesia',
    ],
    answerIndex: 0,
    explanation:
        'Sila ke-4 = kerakyatan yang dipimpin oleh hikmat kebijaksanaan '
        'dalam permusyawaratan/perwakilan (gotong royong).',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question:
        'UUD 1945 disahkan oleh PPKI pada tanggal?',
    options: [
      '18 Agustus 1945',
      '17 Agustus 1945',
      '28 Oktober 1928',
      '1 Juni 1945',
    ],
    answerIndex: 0,
    explanation:
        'PPKI mengesahkan UUD 1945 pada 18 Agustus 1945, sehari setelah '
        'proklamasi kemerdekaan.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question:
        'Sumpah Pemuda pada 28 Oktober 1928 menegaskan satu nusa, '
        'satu bangsa, dan satu?',
    options: ['Bahasa', 'Tanah air', 'Kebudayaan', 'Pemerintahan'],
    answerIndex: 0,
    explanation:
        'Isi Sumpah Pemuda: satu tanah air, satu bangsa, satu bahasa '
        'yaitu bahasa Indonesia.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question:
        'Lembaga yang berwenang mengadili anggota MPR/DPR/DPD '
        'adalah?',
    options: [
      'Mahkamah Konstitusi',
      'Mahkamah Agung',
      'Komisi Yudisial',
      'Badan Pemeriksa Keuangan',
    ],
    answerIndex: 0,
    explanation:
        'MK mengadili pelanggaran hukum oleh anggota MPR, DPR, DPD, '
        'dan presiden/awakutu menurut UUD.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question:
        'Dasar negara Indonesia yang ditetapkan pada 18 Agustus 1945 '
        'adalah?',
    options: [
      'Pancasila',
      'UUD 1945',
      'NKRI',
      'Bhinneka Tunggal Ika',
    ],
    answerIndex: 0,
    explanation:
        'Sidang PPKI 18 Agustus 1945 menetapkan Pancasila sebagai dasar '
        'negara sekaligus mengesahkan UUD 1945.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question:
        'Lembaga negara yang bertugas mengawasi pengelolaan '
        'keuangan negara adalah?',
    options: [
      'Badan Pemeriksa Keuangan (BPK)',
      'Bank Indonesia',
      'Kementerian Keuangan',
      'DPR',
    ],
    answerIndex: 0,
    explanation:
        'BPK memeriksa penggunaan keuangan negara/daerah dan hasil '
        'pemeriksaannya ditindaklanjuti oleh DPR/DPRD.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question:
        'Wilayah NKRI terdiri atas wilayah darat, laut, dan?',
    options: ['Udara', 'Antariksa', 'Pulau-pulau kecil', 'Zona ekonomi'],
    answerIndex: 0,
    explanation:
        'Pasal 1 UUD 1945: NKRI adalah negara kepulauan yang bertatas '
        'bahasa persatuan dengan wilayah yang terdiri atas darat, laut, '
        'dan udara.',
    difficulty: 'sedang',
  ),

  // ===================== TKP =====================
  Question(
    category: 'TKP',
    question:
        'Anda menemukan kesalahan data pada laporan yang akan diserahkan '
        'kepada atasan hari ini. Pilihan tindakan TERBAIK adalah?',
    options: [
      'Segera perbaiki, laporkan ke atasan, dan telusuri penyebabnya',
      'Biarkan karena batas waktu sudah dekat',
      'Perbaiki diam-diam tanpa memberi tahu siapa pun',
      'Alihkan tugas ke rekan lain',
    ],
    answerIndex: 0,
    explanation:
        'TKP menghargai integritas, transparansi, dan tanggung jawab: '
        'koreksi data, komunikasikan, lalu cegah kejadian serupa.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Rekan kerja Anda terus mengerjakan bagian tugasnya melebihi '
        'waktu yang disepakati sehingga proyek terancam terlambat. '
        'Sikap TERBAIK adalah?',
    options: [
      'Tawarkan bantuan dan koordinasikan ulang pembagian tugas',
      'Laporkan rekan tersebut ke atasan segera',
      'Diamkan saja agar tidak dianggap ikut campur',
      'Kerjakan bagian rekan tersebut tanpa memberi tahu siapa pun',
    ],
    answerIndex: 0,
    explanation:
        'Kolaboratif dan solutif: menawarkan bantuan sambil menyelaraskan '
        'pembagian kerja menjaga tim tetap efektif.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda menerima permintaan pekerjaan baru dari atasan padahal '
        'tugas Anda sudah padat. Pilihan yang paling tepat adalah?',
    options: [
      'Sampaikan beban kerja saat ini secara jujur, lalu sepakati '
          'urutan prioritas bersama atasan',
      'Terima semua tanpa komunikasi agar dianggap siap',
      'Tolak permintaan karena bukan urusan Anda',
      'Alihkan seluruh tugas lama ke rekan',
    ],
    answerIndex: 0,
    explanation:
        'Manajemen prioritas + komunikasi terbuka dengan atasan adalah '
        'respons profesional dan dapat dipertanggungjawabkan.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Pelanggan mengeluh dengan nada tinggi atas keterlambatan '
        'layanan. Sikap TERBAIK adalah?',
    options: [
      'Dengarkan dengan tenang, minta maaf atas ketidaknyamanan, '
          'lalu tawarkan solusi konkret',
      'Balas dengan nada keras agar posisi Anda tidak kalah',
      'Arahkan pelanggan ke rekan tanpa penjelasan',
      'Jelaskan bahwa keterlambatan bukan salah Anda',
    ],
    answerIndex: 0,
    explanation:
        'Empati, pengendalian diri, dan fokus solusi — inilah perilaku '
        'pelayanan publik yang dinilai pada TKP.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda mengetahui atasan melanggar aturan administrasi yang kecil. '
        'Tindakan yang paling tepat adalah?',
    options: [
      'Ingatkan secara santun dan privat lebih dulu; bila berlanjut, '
          'ikuti jalur pelaporan resmi',
      'Sebarkan ke rekan-rekan agar atasan jera',
      'Abaikan karena bukan urusan Anda',
      'Simpan informasi itu untuk kepentingan pribadi',
    ],
    answerIndex: 0,
    explanation:
        'Prinsip: koreksi dengan cara yang benar, jaga etika, '
        'dan bila perlu gunakan kanal pelaporan resmi.',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TKP',
    question:
        'Dalam rapat, ide Anda diabaikan tetapi kemudian rekan '
        'menyampaikan ide sama dan disetujui. Respons TERBAIK adalah?',
    options: [
      'Tetap dukung ide tersebut demi tujuan tim, lalu bahas kontribusi '
          'Anda secara profesional saat waktu tepat',
      'Panggil rekan untuk menuntut pengakuan di depan semua orang',
      'Hentikan kerja sama dengan rekan tersebut',
      'Sampaikan ke atasan agar rekan ditegur',
    ],
    answerIndex: 0,
    explanation:
        'Fokus pada hasil tim, jaga hubungan kerja, dan menyampaikan '
        'kontribusi dengan waktu serta nada yang tepat.',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda diminta menandatangani dokumen yang belum Anda baca '
        'secara menyeluruh. Sikap yang tepat adalah?',
    options: [
      'Minta waktu untuk membaca dan memahami isinya terlebih dahulu',
      'Tanda tangani karena atasan sudah meminta',
      'Tanda tangani lalu lempar tanggung jawab bila ada masalah',
      'Minta rekan lain yang membaca lalu Anda tanda tangan',
    ],
    answerIndex: 0,
    explanation:
        'Tanggung jawab personal menuntut Anda memahami isi dokumen '
        'sebelum menyetujui; menunda dengan sopan adalah pilihan aman.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Tim Anda gagal mencapai target bulan ini. Langkah pertama '
        'yang paling tepat adalah?',
    options: [
      'Evaluasi bersama: identifikasi penyebab, data pendukung, '
          'dan rumuskan perbaikan untuk periode berikutnya',
      'Cari kambing hitam di antara anggota tim',
      'Abaikan target bulan depan karena sudah lewat',
      'Laporkan anggota paling lemah ke atasan',
    ],
    answerIndex: 0,
    explanation:
        'Perilaku warga negara / ASN modern: akuntabel, berbasis data, '
        'dan berorientasi perbaikan berkelanjutan.',
    difficulty: 'sedang',
  ),
];
