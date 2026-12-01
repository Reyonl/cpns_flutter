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

  Question(
    category: 'TIU',
    question:
        'Sebuah kolam diisi keran yang mengalir 4 liter/menit. '
        'Kapasitas kolam 120 liter. Berapa menit untuk penuh?',
    options: ['25 menit', '30 menit', '35 menit', '40 menit'],
    answerIndex: 1,
    explanation: 'Waktu = kapasitas ÷ laju alir = 120 ÷ 4 = 30 menit.',
    difficulty: 'mudah',
  ),
  // ===================== TIU (batch 2) =====================
  Question(
    category: 'TIU',
    question: '2, 6, 12, 20, 30, ... Angka selanjutnya adalah?',
    options: ['36', '42', '40', '38'],
    answerIndex: 1,
    explanation:
        'Selisihnya bertambah 2 tiap langkah: +4, +6, +8, +10, lalu +12 → '
        '30 + 12 = 42. Pola lain: n² + n (6² + 6 = 42).',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: '3, 6, 11, 18, 27, ... Angka selanjutnya adalah?',
    options: ['34', '36', '38', '40'],
    answerIndex: 2,
    explanation: 'Pola n² + 2: 1+2=3, 4+2=6, 9+2=11, 16+2=18, 25+2=27, '
        'lalu 36+2 = 38.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: '97, 89, 81, 73, 65, ... Angka selanjutnya adalah?',
    options: ['57', '59', '55', '61'],
    answerIndex: 0,
    explanation: 'Selisih tetap −8: 97−8=89, 89−8=81, 81−8=73, 73−8=65, '
        '65−8 = 57.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: '2, 3, 5, 8, 12, 17, ... Angka selanjutnya adalah?',
    options: ['21', '22', '23', '24'],
    answerIndex: 2,
    explanation: 'Selisihnya bertambah 1: +1, +2, +3, +4, +5, lalu +6 → '
        '17 + 6 = 23.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: 'A, C, F, J, O, ... Huruf selanjutnya adalah?',
    options: ['T', 'U', 'S', 'V'],
    answerIndex: 1,
    explanation: 'Loncatan huruf +2, +3, +4, +5, lalu +6: O ke-15 → '
        '15 + 6 = 21 = huruf U.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question:
        'Umur ayah 40 tahun dan umur anak 10 tahun. Berapa tahun lagi '
        'umur ayah 3 kali umur anak?',
    options: ['4 tahun', '5 tahun', '6 tahun', '10 tahun'],
    answerIndex: 1,
    explanation: '40 + t = 3 × (10 + t) → 40 + t = 30 + 3t → 10 = 2t → '
        't = 5 tahun (ayah 45, anak 15).',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: 'Seorang pengendara melaju 60 km/jam selama 2,5 jam. '
        'Berapa jarak yang ditempuh?',
    options: ['120 km', '150 km', '180 km', '140 km'],
    answerIndex: 1,
    explanation: 'Jarak = kecepatan × waktu = 60 × 2,5 = 150 km.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: '15% dari 240 adalah?',
    options: ['30', '36', '40', '32'],
    answerIndex: 1,
    explanation: '15% × 240 = 0,15 × 240 = 36.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: '3/4 + 1/8 = ...',
    options: ['4/12', '7/8', '5/8', '1/2'],
    answerIndex: 1,
    explanation: '3/4 = 6/8, maka 6/8 + 1/8 = 7/8.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question:
        'Rata-rata 5 angka adalah 60. Empat angka pertama adalah 58, 62, 55, '
        'dan 65. Angka kelima adalah?',
    options: ['58', '60', '62', '64'],
    answerIndex: 1,
    explanation: 'Total 5 angka = 5 × 60 = 300. Total empat angka pertama = '
        '240, maka angka kelima = 300 − 240 = 60.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: 'Harga barang Rp200.000 setelah diskon 15% menjadi?',
    options: ['Rp170.000', 'Rp175.000', 'Rp180.000', 'Rp165.000'],
    answerIndex: 0,
    explanation: 'Diskon = 15% × 200.000 = 30.000; harga akhir = '
        '200.000 − 30.000 = Rp170.000.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question:
        'Seorang pekerja menyelesaikan 1/4 bagian pekerjaan setiap hari. '
        'Berapa hari untuk menyelesaikan seluruh pekerjaan?',
    options: ['3 hari', '4 hari', '5 hari', '2 hari'],
    answerIndex: 1,
    explanation: '1 ÷ 1/4 = 4 hari.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: 'Buku : Penulis :: Lukisan : ...',
    options: ['Kuas', 'Cat', 'Pelukis', 'Kanvas'],
    answerIndex: 2,
    explanation: 'Penulis adalah pembuat buku; pelukis adalah pembuat '
        'lukisan (kuas, cat, kanvas adalah alat/bahan).',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: 'Dokter : Rumah sakit :: Guru : ...',
    options: ['Buku', 'Sekolah', 'Siswa', 'Papan tulis'],
    answerIndex: 1,
    explanation: 'Rumah sakit adalah tempat dokter bekerja; sekolah adalah '
        'tempat guru bekerja.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: 'Uang : Belanja :: Senjata : ...',
    options: ['Perang', 'Tentara', 'Pistol', 'Baja'],
    answerIndex: 0,
    explanation: 'Uang dipakai untuk belanja; senjata dipakai untuk '
        'perang (fungsi/pemakaian, bukan benda penyusunnya).',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question:
        'Beberapa siswa adalah atlet. Semua atlet berlatih. '
        'Kesimpulan yang PASTI benar adalah?',
    options: [
      'Semua siswa berlatih',
      'Beberapa siswa berlatih',
      'Semua yang berlatih adalah atlet',
      'Tidak ada kesimpulan yang pasti',
    ],
    answerIndex: 1,
    explanation: 'Himpunan atlet termasuk dalam yang berlatih, dan ada '
        'siswa yang merupakan atlet — jadi beberapa siswa berlatih.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: 'Perbandingan 2 : 5 = 12 : ...',
    options: ['24', '28', '30', '35'],
    answerIndex: 2,
    explanation: '12 ÷ 2 = 6, maka 5 × 6 = 30.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: 'Luas lingkaran dengan jari-jari 7 cm (π = 22/7) adalah?',
    options: ['144 cm²', '154 cm²', '156 cm²', '148 cm²'],
    answerIndex: 1,
    explanation: 'L = π r² = 22/7 × 7 × 7 = 154 cm².',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question:
        'Keliling persegi panjang 36 cm dengan panjang 12 cm. '
        'Berapa lebarnya?',
    options: ['6 cm', '8 cm', '12 cm', '10 cm'],
    answerIndex: 0,
    explanation: 'Lebar = (keliling ÷ 2) − panjang = 18 − 12 = 6 cm.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: 'Jika sekarang pukul 09.15, berapa pukul 3 jam 45 menit lagi?',
    options: ['12.60', '13.00', '13.15', '12.30'],
    answerIndex: 1,
    explanation: '09.15 + 3 jam = 12.15, ditambah 45 menit = 13.00.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question: 'Jika 3x + 5 = 20, maka x = ...',
    options: ['3', '4', '5', '6'],
    answerIndex: 2,
    explanation: '3x = 15, maka x = 5.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question:
        'Jika A = 1, B = 2, C = 3, ... maka jumlah nilai huruf pada '
        'kata "CAT" adalah?',
    options: ['22', '23', '24', '26'],
    answerIndex: 2,
    explanation: 'C = 3, A = 1, T = 20 → 3 + 1 + 20 = 24.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TIU',
    question: '8, 16, 32, 64, ... Angka selanjutnya adalah?',
    options: ['96', '128', '120', '100'],
    answerIndex: 1,
    explanation: 'Pola dikalikan 2 tiap langkah: 64 × 2 = 128.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TIU',
    question:
        'Semua A adalah B. Semua B adalah C. Kesimpulan yang PASTI benar '
        'adalah?',
    options: [
      'Semua C adalah A',
      'Semua A adalah C',
      'Beberapa A adalah C',
      'Tidak ada kesimpulan',
    ],
    answerIndex: 1,
    explanation: 'Silogisme kata sambung: himpunan A ada di dalam B, dan '
        'B ada di dalam C, sehingga A pasti ada di dalam C.',
    difficulty: 'sedang',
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

  // ===================== TWK (batch 2) =====================
  Question(
    category: 'TWK',
    question: 'Jumlah sila dalam Pancasila adalah?',
    options: ['Tiga', 'Empat', 'Lima', 'Enam'],
    answerIndex: 2,
    explanation: 'Pancasila terdiri atas lima sila (panca = lima).',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Sila pertama Pancasila berbunyi?',
    options: [
      'Ketuhanan Yang Maha Esa',
      'Kemanusiaan yang adil dan beradab',
      'Persatuan Indonesia',
      'Keadilan sosial bagi seluruh rakyat Indonesia',
    ],
    answerIndex: 0,
    explanation: 'Sila ke-1: Ketuhanan Yang Maha Esa, dilambangkan bintang.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Lambang sila kedua Pancasila adalah?',
    options: ['Bintang', 'Rantai', 'Pohon beringin', 'Padi dan kapas'],
    answerIndex: 1,
    explanation: 'Sila ke-2 (Kemanusiaan yang adil dan beradab) '
        'dilambangkan rantai emas.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Pohon beringin melambangkan sila ke-?',
    options: ['Kedua', 'Ketiga', 'Keempat', 'Kelima'],
    answerIndex: 1,
    explanation: 'Pohon beringin melambangkan sila ke-3, Persatuan '
        'Indonesia — tempat berlindung bagi seluruh rakyat.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Padi dan kapas melambangkan sila ke-?',
    options: ['Ketiga', 'Keempat', 'Kelima', 'Pertama'],
    answerIndex: 2,
    explanation: 'Padi dan kapas melambangkan sila ke-5, Keadilan sosial '
        'bagi seluruh rakyat Indonesia (pangan dan sandang).',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Pancasila disahkan sebagai dasar negara pada tanggal?',
    options: [
      '1 Juni 1945',
      '17 Agustus 1945',
      '18 Agustus 1945',
      '28 Oktober 1928',
    ],
    answerIndex: 2,
    explanation: 'Secara resmi disahkan bersama UUD 1945 oleh PPKI pada '
        '18 Agustus 1945. (1 Juni 1945 adalah pidato usulan Soekarno)',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TWK',
    question: 'Badan yang menyelidiki usaha-usaha persiapan kemerdekaan '
        'adalah?',
    options: ['BPUPKI', 'PPKI', 'KNIP', 'DPR'],
    answerIndex: 0,
    explanation: 'BPUPKI (Badan Penyelidik Usaha-usaha Persiapan '
        'Kemerdekaan Indonesia) dibentuk 1 Maret 1945.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Ketua BPUPKI adalah?',
    options: [
      'Ir. Soekarno',
      'Dr. Radjiman Wedyodiningrat',
      'Mohammad Hatta',
      'Soepomo',
    ],
    answerIndex: 1,
    explanation: 'BPUPKI diketuai Dr. K.R.T. Radjiman Wedyodiningrat, '
        'dengan wakil Ichibangase Yosio dan R.P. Soeroso.',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TWK',
    question: 'Piagam Jakarta (Jakarta Charter) disusun pada tanggal?',
    options: [
      '22 Juni 1945',
      '1 Juni 1945',
      '29 Mei 1945',
      '18 Agustus 1945',
    ],
    answerIndex: 0,
    explanation: 'Piagam Jakarta disepakati Panitia Sembilan pada 22 Juni '
        '1945, memuat rumusan dasar negara sebelum perubahan sila pertama.',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TWK',
    question:
        'Perubahan sila pertama Piagam Jakarta menjadi "Ketuhanan Yang Maha '
        'Esa" dilakukan untuk menghormati?',
    options: [
      'Bangsa Belanda',
      'Umat non-Muslim Indonesia bagian timur',
      'PBB',
      'Negara tetangga',
    ],
    answerIndex: 1,
    explanation: 'Tujuh kata dalam sila pertama diganti demi menjaga '
        'kesatuan dan menghormati keberatan tokoh Indonesia timur.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Bhinneka Tunggal Ika diambil dari kitab?',
    options: ['Sutasoma', 'Negarakertagama', 'Pararaton', 'Ramayana'],
    answerIndex: 0,
    explanation: 'Berasal dari Kakawin Sutasoma karya Mpu Tantular pada '
        'masa Majapahit.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Organisasi pergerakan nasional yang berdiri 20 Mei 1908 '
        'adalah?',
    options: ['Sarekat Islam', 'Budi Utomo', 'Indische Partij', 'PNI'],
    answerIndex: 1,
    explanation: 'Budi Utomo berdiri 20 Mei 1908 dan diperingati sebagai '
        'Hari Kebangkitan Nasional.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Hari Sumpah Pemuda diperingati setiap tanggal?',
    options: ['28 Oktober', '2 Mei', '20 Mei', '10 November'],
    answerIndex: 0,
    explanation: 'Sumpah Pemuda dicetuskan pada Kongres Pemuda II, '
        '28 Oktober 1928.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Hari Pendidikan Nasional diperingati setiap tanggal?',
    options: ['2 Mei', '1 Juni', '20 Mei', '17 Agustus'],
    answerIndex: 0,
    explanation: '2 Mei adalah Hari Pendidikan Nasional, bertepatan dengan '
        'kelahiran Ki Hajar Dewantara.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Masa jabatan Presiden dan Wakil Presiden Indonesia adalah?',
    options: ['4 tahun', '5 tahun', '6 tahun', '7 tahun'],
    answerIndex: 1,
    explanation: 'Pasal 7 UUD 1945: 5 tahun, dan dapat dipilih kembali '
        'untuk satu kali masa jabatan.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Amandemen UUD 1945 dilakukan sebanyak?',
    options: ['Satu kali', 'Dua kali', 'Tiga kali', 'Empat kali'],
    answerIndex: 3,
    explanation: 'Amandemen UUD 1945 terjadi empat kali: 1999, 2000, 2001, '
        'dan 2002.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Lembaga yang berwenang menguji undang-undang terhadap UUD '
        'adalah?',
    options: [
      'Mahkamah Agung',
      'Mahkamah Konstitusi',
      'Komisi Yudisial',
      'DPR',
    ],
    answerIndex: 1,
    explanation: 'Mahkamah Konstitusi menguji UU terhadap UUD 1945 '
        '(judicial review).',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Anggota DPR dipilih melalui?',
    options: [
      'Pemilihan umum',
      'Penunjukan presiden',
      'Musyawarah partai',
      'Seleksi MPR',
    ],
    answerIndex: 0,
    explanation: 'Anggota DPR dipilih rakyat melalui pemilihan umum.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Lembaga negara yang menjalankan kekuasaan kehakiman '
        'tertinggi adalah?',
    options: [
      'Mahkamah Agung',
      'Mahkamah Konstitusi',
      'Kejaksaan Agung',
      'Kepolisian',
    ],
    answerIndex: 0,
    explanation: 'Mahkamah Agung adalah puncak kekuasaan kehakiman di '
        'lingkungan peradilan umum.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TWK',
    question: 'Bendera Indonesia berwarna?',
    options: [
      'Merah putih',
      'Merah putih biru',
      'Putih merah',
      'Merah kuning',
    ],
    answerIndex: 0,
    explanation: 'Sang Saka Merah Putih: merah di atas, putih di bawah.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Bahasa negara Indonesia adalah?',
    options: [
      'Bahasa Jawa',
      'Bahasa Indonesia',
      'Bahasa Melayu',
      'Bahasa Sunda',
    ],
    answerIndex: 1,
    explanation: 'Pasal 36 UUD 1945: bahasa negara adalah Bahasa Indonesia.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Lagu kebangsaan Indonesia adalah?',
    options: [
      'Indonesia Raya',
      'Garuda Pancasila',
      'Bagimu Negeri',
      'Halo-Halo Bandung',
    ],
    answerIndex: 0,
    explanation: 'Indonesia Raya ciptaan W.R. Supratman.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Semboyan negara Indonesia adalah?',
    options: [
      'Bhinneka Tunggal Ika',
      'Tut Wuri Handayani',
      'Jalesveva Jayamahe',
      'Kartika Eka Paksi',
    ],
    answerIndex: 0,
    explanation: 'Bhinneka Tunggal Ika tertulis pada pita yang dicengkeram '
        'Garuda Pancasila.',
    difficulty: 'mudah',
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
  Question(
    category: 'TWK',
    question: 'Wilayah Negara Kesatuan Republik Indonesia membentang dari?',
    options: [
      'Sabang sampai Merauke',
      'Maros sampai Makassar',
      'Pontianak sampai Manado',
      'Kupang sampai Ambon',
    ],
    answerIndex: 0,
    explanation: 'Wilayah NKRI membentang dari Sabang (Aceh) di barat '
        'sampai Merauke (Papua) di timur.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TWK',
    question: 'Semangat "gotong royong" merupakan bagian dari sila ke-?',
    options: ['Pertama', 'Kedua', 'Ketiga', 'Keempat'],
    answerIndex: 3,
    explanation: 'Sila ke-4: kerakyatan yang dipimpin oleh hikmat '
        'kebijaksanaan dalam permusyawaratan/perwakilan.',
    difficulty: 'sedang',
  ),
  // ===================== TKP (batch 2) =====================
  Question(
    category: 'TKP',
    question:
        'Anda menunggu layanan di kantor namun petugas terlambat datang. '
        'Pilihan TERBAIK adalah?',
    options: [
      'Menunggu dengan sabar dan menanyakan estimasi waktu secara sopan',
      'Mengompor keras agar petugas datang lebih cepat',
      'Meninggalkan kantor tanpa laporan',
      'Menyalahkan petugas di media sosial',
    ],
    answerIndex: 0,
    explanation: 'Kesabaran dan komunikasi sopan adalah ciri profesionalisme '
        'ASN, meski ada keterlambatan.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda menemukan selembar uang di kantor. Tindakan yang tepat adalah?',
    options: [
      'Serahkan ke petugas/KPPN atau atasan dengan jujur',
      'Diambil dan dipakai sendiri',
      'Ditahan sementara bila pemilik datang',
      'Dibagi dengan rekan dekat',
    ],
    answerIndex: 0,
    explanation: 'Integritas dan kejujuran adalah inti TKP.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda melihat rekan kerja memproyeksi tugasnya kepada Anda terus-menerus. '
        'Tindakan TERBAIK adalah?',
    options: [
      'Membantu sambil menyampaikan bahwa tugas Anda juga padat, ajak atasan '
          'untuk membagi beban',
      'Menerima semua tugas tanpa kata-kata',
      'Menolak sepenuhnya dan mengabaikan rekan tersebut',
      'Mengurungkan diri dan mengeluh pada orang lain',
    ],
    answerIndex: 0,
    explanation: 'Kolaborasi yang seimbang + komunikasi dengan atasan agar '
        'beban kerja adil.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda diberi tugas yang belum pernah dikerjakan sebelumnya. '
        'Sikap yang terbaik adalah?',
    options: [
      'Belajar dan mencari informasi, tanya kepada yang lebih berpengalaman',
      'Menolak karena belum pernah dilakukan',
      'Mengerjakan berdasarkan dugaan tanpa acuan',
      'Menunda tugas sampai ada instruksi lebih detail',
    ],
    answerIndex: 0,
    explanation: 'Inisiatif belajar dan kesediaan belajar hal baru '
        '(learnability) adalah kompetensi ASN.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Ketiga rekan kerja Anda saling bertengkar dan mengganggu '
        'kinerja tim. Langkah pertama yang tepat adalah?',
    options: [
      'Mediasi: ajak mereka berbicara secara santun untuk menemukan solusi',
      'Pilih pihak salah satu rekan',
      'Biarkan mereka sendiri menyelesaikan',
      'Lapor ke atasan untuk memindahkan salah satu karyawan',
    ],
    answerIndex: 0,
    explanation: 'Penyelesaian konflik secara damai dan profesional '
        'mempertahankan semangat tim.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Pelanggan datang ke kantor pada akhir jam kerja. Sikap terbaik?',
    options: [
      'Tetap melayani dengan ramah atau janjikan jadwal berikutnya '
          'secara jelas',
      'Tolak karena jam kerja sudah selesai',
      'Biarkan pelanggan menunggu tanpa informasi',
      'Arahkan pelanggan ke rekan tanpa penjelasan',
    ],
    answerIndex: 0,
    explanation: 'Pelayanan publik harus ramah dan transparan, jangan '
        'mengabaikan warga.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda diberi tugas yang deadline-nya sangat rapat. '
        'Langkah pertama yang terbaik adalah?',
    options: [
      'Buat daftar prioritas dan rencana kerja terstruktur',
      'Mengerjakan sembarangan agar cepat selesai',
      'Minta tugas dialihkan ke orang lain',
      'Tidak berespons sampai ada instruksi lebih lanjut',
    ],
    answerIndex: 0,
    explanation: 'Manajemen waktu dan prioritas adalah kunci menyelesaikan '
        'tugas tepat waktu.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda melihat atasan melakukan tindakan yang tidak etis '
        '(misalnya menerima uang suap). Tindakan TERBAIK adalah?',
    options: [
      'Laporkan melalui kanal pelaporan resmi (LAPOR/wakil atasan)',
      'Ikut serta agar tidak dianggap melenceng',
      'Diam saja karena atasan adalah atasan',
      'Sebarkan ke rekan kerja',
    ],
    answerIndex: 0,
    explanation: 'Whistleblowing melalui kanal resmi adalah tanggung jawab '
        'ASN, bukan keberanian pribadi.',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda diberi tanggung jawab mengurus data pribadi warga. '
        'Sikap yang tepat adalah?',
    options: [
      'Menjaga kerahasiaan dan tidak membuka data kepada pihak tidak berwajib',
      'Membagikan data ke rekan untuk diskusi',
      'Menggunakan data untuk kepentingan pribadi',
      'Menyimpan data di komputer publik',
    ],
    answerIndex: 0,
    explanation: 'Keamanan data dan kerahasiaan warga harus dijaga '
        '(prinsip perlindungan data pribadi / UU PDP).',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda menerima pujian atas pekerjaan yang sebenarnya dilakukan '
        'rekan kerja. Tindakan yang tepat adalah?',
    options: [
      'Terima pujian dan jelaskan kontribusi rekan kerja yang sebenarnya',
      'Terima pujian tanpa mengaku-aku',
      'Menolak pujian dan menyalahkan rekan',
      'Mengabaikan pujian',
    ],
    answerIndex: 0,
    explanation: 'Integritas: jangan menilai orang lain secara curang dan '
        'jangan mengklaim pekerjaan orang lain.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda mengalami kesulitan dalam menyelesaikan tugas. '
        'Tindakan yang terbaik adalah?',
    options: [
      'Tanya kepada atasan atau rekan yang lebih berpengalaman',
      'Biarkan tugas tidak selesai',
      'Mengakibatkan orang lain untuk melakukan tugas Anda',
      'Menunda tugas tanpa memberitahu siapa pun',
    ],
    answerIndex: 0,
    explanation: 'Kesediaan belajar dan mencari bantuan adalah sikap '
        'profesional.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Rekan kerja Anda sering datang terlambat ke kantor. '
        'Tindakan TERBAIK adalah?',
    options: [
      'Ingatkan secara pribadi dan sopan tentang ketertiban waktu',
      'Mengabaikan perilaku tersebut',
      'Melaporkan langsung ke atasan tanpa bertanya',
      'Mengikutinya datang terlambat juga',
    ],
    answerIndex: 0,
    explanation: 'Koreksi rekan dengan cara yang benar dan sopan sebelum '
        'melibatkan atasan.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda ditugaskan memimpin tim projek. Langkah pertama yang '
        'terbaik adalah?',
    options: [
      'Ajak anggota tim membahas tujuan dan membagi tugas bersama',
      'Memberi tugas semuanya kepada diri sendiri',
      'Menunggu instruksi detail dari atasan',
      'Memilih anggota favorit untuk bekerja',
    ],
    answerIndex: 0,
    explanation: 'Kepemimpinan yang baik melibatkan anggota tim dan '
        'membagi tugas secara adil.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda bekerja dengan rekan yang memiliki pendapat berbeda. '
        'Sikap terbaik adalah?',
    options: [
      'Dengarkan pendapat mereka dan cari solusi bersama',
      'Insisten pada pendapat Anda',
      'Menghindari rekan tersebut',
      'Menurunkan pendapat mereka di depan umum',
    ],
    answerIndex: 0,
    explanation: 'Toleransi dan kolaborasi adalah kunci kerja tim '
        'yang harmonis.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda diberi tugas administratif yang berulang. '
        'Sikap terbaik adalah?',
    options: [
      'Tetap bekerja dengan teliti dan sungguh-sungguh',
      'Mengerjakan dengan sembarangan karena boros',
      'Menunda pekerjaan',
      'Mengabaikan detail kecil',
    ],
    answerIndex: 0,
    explanation: 'Ketelitian dan konsistensi adalah nilai ASN yang '
        'dinilai di TKP.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda melihat korupsi kecil dalam instansi. '
        'Tindakan TERBAIK adalah?',
    options: [
      'Laporkan melalui kanal pelaporan resmi yang tersedia',
      'Ikut serta agar tidak terasing',
      'Diam saja karena tidak ada bukti yang kuat',
      'Mengancam pelaku korupsi',
    ],
    answerIndex: 0,
    explanation: 'Integritas dan keberanian melaporkan melalui kanal resmi '
        'adalah tanggung jawab warga negara.',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TKP',
    question:
        'Atasan memberi instruksi yang jelas bertentangan dengan aturan. '
        'Tindakan TERBAIK adalah?',
    options: [
      'Konfirmasi lagi dengan sopan, sampaikan aturan yang berlaku, '
          'dan minta keputusan tertulis bila perlu',
      'Langsung ikuti karena atasan yang memerintah',
      'Menolak kasar dan meninggalkan tempat kerja',
      'Mengerjakan diam-diam tanpa komunikasi',
    ],
    answerIndex: 0,
    explanation: 'Profesionalisme menuntut menyampaikan keberatan secara '
        'konstruktif dan mengikuti kanal yang benar.',
    difficulty: 'sulit',
  ),
  Question(
    category: 'TKP',
    question:
        'Target bulanan tim tidak tercapai. Langkah pertama yang tepat?',
    options: [
      'Evaluasi penyebab bersama tim dan susun rencana perbaikan',
      'Mencari kambing hitam di antara anggota tim',
      'Mengabaikan target bulan depan',
      'Melaporkan anggota yang paling lemah ke atasan',
    ],
    answerIndex: 0,
    explanation: 'Sikap akuntabel: mengakui, menganalisis data, lalu '
        'memperbaiki — bukan menyalahkan.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda diminta menggantikan rekan yang cuti mendadak. '
        'Sikap TERBAIK adalah?',
    options: [
      'Terima dan koordinasikan prioritas tugas agar tidak ada yang '
          'tertunda',
      'Menolak karena bukan tugas Anda',
      'Mengerjakan setengah hati',
      'Membiarkan tugas rekan tidak dikerjakan',
    ],
    answerIndex: 0,
    explanation: 'Fleksibilitas dan rasa tanggung jawab tim diuji saat '
        'ada keadaan tak terduga.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Rekan kerja sering meminjam peralatan kantor tanpa izin. '
        'Tindakan TERBAIK adalah?',
    options: [
      'Ingatkan dengan santun dan sepakati aturan pakai bareng',
      'Memindahkan peralatan ke rumah',
      'Melaporkan langsung ke atasan tanpa komunikasi',
      'Mengabaikan karena barang milik kantor',
    ],
    answerIndex: 0,
    explanation: 'Masalah kecil diselesaikan lewat komunikasi langsung '
        'dulu sebelum eskalasi.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda menerima masukan kritik dari rekan yang lebih muda. '
        'Sikap TERBAIK adalah?',
    options: [
      'Terima dengan terbuka, evaluasi apakah masukan itu bermanfaat',
      'Menolak karena belum berpengalaman',
      'Membalas kritik dengan menyerang balik',
      'Mengabaikan dan menjauhi rekan tersebut',
    ],
    answerIndex: 0,
    explanation: 'Keterbukaan pada umpan balik tidak mengenal hierarki '
        'usia/jabatan.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda menemukan kesalahan pada dokumen resmi yang akan dikirim '
        'ke instansi lain. Tindakan TERBAIK adalah?',
    options: [
      'Perbaiki dulu dan pastikan tidak ada data keliru sebelum dikirim',
      'Kirim saja, toh hanya kesalahan kecil',
      'Kirim sambil menunggu konfirmasi dari penerima',
      'Biarkan penerima yang menemukan sendiri',
    ],
    answerIndex: 0,
    explanation: 'Ketelitian sebelum tindakan permanen mencegah masalah '
        'yang lebih besar.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Rekan tim Anda sering bermain ponsel saat rapat. '
        'Tindakan TERBAIK adalah?',
    options: [
      'Ingatkan dengan sopan agar rapat lebih fokus',
      'Mengabaikan karena itu urusan pribadi',
      'Melaporkan ke atasan setiap kali terjadi',
      'Menyalakan ponsel sendiri sebagai bentuk protes',
    ],
    answerIndex: 0,
    explanation: 'Koreksi ringan dan langsung lebih efektif daripada '
        'mengeluh atau eskalasi berlebihan.',
    difficulty: 'sedang',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda mendapat pujian dari atasan atas hasil kerja tim. '
        'Sikap TERBAIK adalah?',
    options: [
      'Terima dengan rendah hati dan sebutkan kontribusi tim',
      'Mengambil seluruh pujian untuk diri sendiri',
      'Menolak pujian dan mengkritik hasil kerja tim',
      'Menceritakan pujian ke media sosial',
    ],
    answerIndex: 0,
    explanation: 'Rendah hati dan menghargai tim menunjukkan kepribadian '
        'ASN yang matang.',
    difficulty: 'mudah',
  ),
  Question(
    category: 'TKP',
    question:
        'Anda diminta membuat laporan dalam waktu singkat sementara '
        'data belum lengkap. Tindakan TERBAIK adalah?',
    options: [
      'Sampaikan data yang ada beserta keterbatasannya secara transparan',
      'Mengarang data agar laporan terlihat lengkap',
      'Menolak membuat laporan',
      'Menunda laporan tanpa memberi kabar',
    ],
    answerIndex: 0,
    explanation: 'Integritas data: transparansi tentang keterbatasan '
        'lebih baik daripada memanipulasi.',
    difficulty: 'sedang',
  ),
];
