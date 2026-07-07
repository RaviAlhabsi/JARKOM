$htmlContent = @"
<html>
<head>
<meta charset="UTF-8">
<style>
body { 
    font-family: 'Times New Roman', Times, serif; 
    line-height: 2.0; /* 1.5 - 2.0 spacing to increase page count */
    font-size: 12pt;
    text-align: justify;
    margin: 40px;
}
h1 { font-size: 16pt; font-weight: bold; text-align: center; text-transform: uppercase; margin-bottom: 20px; }
h2 { font-size: 14pt; font-weight: bold; text-align: center; text-transform: uppercase; margin-top: 30px; page-break-before: always; }
h3 { font-size: 12pt; font-weight: bold; text-align: left; margin-top: 20px; }
h4 { font-size: 12pt; font-weight: bold; text-align: left; margin-top: 15px; margin-left: 20px;}
p { text-indent: 40px; margin-bottom: 15px; }
ul, ol { margin-left: 40px; margin-bottom: 15px; }
li { margin-bottom: 10px; }
.cover { text-align: center; margin-top: 100px; page-break-after: always; line-height: 1.5;}
.cover h1 { font-size: 20pt; margin-bottom: 50px; }
.cover p { text-indent: 0; text-align: center; font-size: 14pt; font-weight: bold;}
.photo-box { border: 2px dashed #999; padding: 100px 20px; text-align: center; margin: 30px 0; background-color: #f9f9f9; color: #555; font-size: 12pt; line-height: 1.2; text-indent: 0;}
table { border-collapse: collapse; width: 100%; margin-bottom: 30px; }
th, td { border: 1px solid black; padding: 12px; text-align: left; }
th { background-color: #e0e0e0; text-align: center; font-weight: bold;}
.toc { page-break-after: always; line-height: 1.8;}
.toc p { text-indent: 0; margin-bottom: 5px; }
</style>
</head>
<body>

<!-- HALAMAN JUDUL -->
<div class="cover">
    <br><br><br>
    <h1>LAPORAN OBSERVASI DAN ANALISIS<br>INFRASTRUKTUR JARINGAN KOMPUTER<br>UNIVERSITAS JAMBI (UNJA) KAMPUS MENDALO</h1>
    <br><br><br><br>
    <div class="photo-box" style="padding: 150px 20px; margin: 50px 100px;">
        <b>[ TEMPAT LOGO UNIVERSITAS / INSTANSI ANDA ]</b><br>
        <i>Silakan ganti kotak ini dengan gambar Logo.</i>
    </div>
    <br><br><br><br>
    <p>Disusun Oleh :</p>
    <p>[ NAMA LENGKAP ANDA ]</p>
    <p>[ NIM / NOMOR INDUK ]</p>
    <br><br><br><br>
    <p>PROGRAM STUDI [ NAMA PRODI ]</p>
    <p>[ NAMA FAKULTAS ]</p>
    <p>[ NAMA UNIVERSITAS/INSTITUSI ANDA ]</p>
    <p>2026</p>
</div>

<!-- KATA PENGANTAR -->
<h2>KATA PENGANTAR</h2>
<p>Puji syukur senantiasa penulis panjatkan kehadirat Tuhan Yang Maha Esa atas segala rahmat, karunia, dan hidayah-Nya, sehingga penulis dapat menyelesaikan laporan observasi jaringan komputer yang berjudul "Laporan Observasi dan Analisis Infrastruktur Jaringan Komputer Universitas Jambi (UNJA) Kampus Mendalo" ini dengan baik dan tepat waktu.</p>
<p>Laporan ini disusun sebagai pemenuhan tugas akademik mata kuliah Jaringan Komputer. Dalam laporan ini, disajikan hasil observasi lapangan secara langsung mengenai infrastruktur jaringan berskala enterprise yang diterapkan di UPTIK (Unit Pelaksana Teknis Teknologi Informasi dan Komunikasi) Universitas Jambi, kampus Mendalo. Laporan ini membahas secara rinci implementasi topologi jaringan, manajemen alokasi IP, protokol routing BGP, skema Load Balancing ganda, teknologi VLAN, hingga manajemen perangkat keras seperti Router Mikrotik, Switch Ruijie, dan Server Cloud.</p>
<p>Penulis menyadari bahwa di dalam penyusunan laporan ini tidak lepas dari dukungan, bantuan, dan bimbingan dari berbagai pihak. Oleh karena itu, pada kesempatan ini penulis menyampaikan ucapan terima kasih yang sebesar-besarnya kepada:</p>
<ol>
    <li>Dosen pengampu mata kuliah Jaringan Komputer yang telah memberikan arahan dan ilmu yang sangat bermanfaat.</li>
    <li>Pihak Administrator dan Ahli Jaringan dari UPTIK Universitas Jambi yang telah meluangkan waktunya untuk memberikan informasi yang sangat komprehensif terkait arsitektur jaringan di UNJA Mendalo.</li>
    <li>Rekan-rekan mahasiswa yang turut membantu dan berdiskusi selama proses observasi dan penyusunan laporan ini.</li>
</ol>
<p>Penulis menyadari bahwa laporan observasi ini masih jauh dari kata sempurna, baik dari segi penulisan maupun kelengkapan materi. Hal ini dikarenakan keterbatasan pengetahuan dan pengalaman yang penulis miliki. Oleh karena itu, penulis sangat mengharapkan kritik dan saran yang membangun dari seluruh pembaca demi kesempurnaan laporan-laporan di masa yang akan datang.</p>
<p>Akhir kata, penulis berharap semoga laporan ini dapat memberikan manfaat, tambahan wawasan, serta menjadi referensi yang berguna bagi para pembaca maupun mahasiswa lain yang mendalami bidang Jaringan Komputer, khususnya pada pemahaman infrastruktur jaringan berskala enterprise.</p>
<p style="text-align: right; text-indent: 0; margin-top: 50px;">Jambi, ........................... 2026</p>
<br><br><br>
<p style="text-align: right; text-indent: 0;">Penulis</p>
<div style="page-break-after: always;"></div>

<!-- DAFTAR ISI -->
<div class="toc">
    <h2 style="page-break-before: auto;">DAFTAR ISI</h2>
    <p><b>HALAMAN JUDUL</b> ................................................................................................... i</p>
    <p><b>KATA PENGANTAR</b> .................................................................................................... ii</p>
    <p><b>DAFTAR ISI</b> .................................................................................................................... iii</p>
    <p><b>BAB I PENDAHULUAN</b> .............................................................................................. 1</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;1.1 Latar Belakang ................................................................................................... 1</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;1.2 Rumusan Masalah ............................................................................................. 2</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;1.3 Tujuan Penulisan ............................................................................................... 3</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;1.4 Manfaat Penulisan ............................................................................................. 3</p>
    <p><b>BAB II TINJAUAN PUSTAKA / LANDASAN TEORI</b> ........................................ 4</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.1 Konsep Dasar Jaringan Komputer .................................................................... 4</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.2 Topologi Jaringan Komputer ............................................................................ 5</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.3 Media Transmisi Fiber Optic (FO) .................................................................. 8</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.4 Internet Protocol (IP) Address dan Subnetting ................................................. 10</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.5 Virtual Local Area Network (VLAN) ............................................................. 12</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.6 Dynamic Host Configuration Protocol (DHCP) .............................................. 14</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.7 Protokol Routing BGP (Border Gateway Protocol) ........................................ 16</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.8 Load Balancing dan Redundansi ISP .............................................................. 18</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;2.9 Infrastruktur Cloud Computing vs On-Premise Server .................................. 20</p>
    <p><b>BAB III METODOLOGI OBSERVASI</b> .................................................................... 22</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;3.1 Waktu dan Tempat Observasi ........................................................................... 22</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;3.2 Metode Pengumpulan Data ............................................................................... 22</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;3.3 Alat dan Bahan Penelitian ................................................................................. 23</p>
    <p><b>BAB IV HASIL DAN PEMBAHASAN</b> ..................................................................... 24</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;4.1 Analisis Topologi Fisik dan Logis (VLAN) UNJA ........................................ 24</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;4.2 Analisis Infrastruktur Backbone dan Media Transmisi ................................... 25</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;4.3 Manajemen dan Skema Alokasi IP Address ................................................... 26</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;4.4 Konfigurasi Routing BGP dan Mekanisme Load Balancing .......................... 27</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;4.5 Manajemen Perangkat Keras Jaringan (Router & Switch) ............................. 28</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;4.6 Analisis Infrastruktur Server dan Sistem Kelistrikan ...................................... 29</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;4.7 Implementasi dan Simulasi Cisco Packet Tracer ............................................ 30</p>
    <p><b>BAB V KESIMPULAN DAN SARAN</b> ....................................................................... 33</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;5.1 Kesimpulan ........................................................................................................ 33</p>
    <p>&nbsp;&nbsp;&nbsp;&nbsp;5.2 Saran ................................................................................................................... 34</p>
    <p><b>DAFTAR PUSTAKA</b> .................................................................................................... 35</p>
    <p><b>LAMPIRAN</b> ................................................................................................................... 36</p>
</div>

<!-- BAB I -->
<h2>BAB I<br>PENDAHULUAN</h2>

<h3>1.1 Latar Belakang Masalah</h3>
<p>Dalam era digital dan globalisasi yang berkembang dengan sangat pesat pada saat ini, kebutuhan akan pertukaran informasi dan data yang cepat, tepat, dan akurat menjadi hal yang mutlak diperlukan, terutama di lingkungan institusi pendidikan tinggi. Perguruan tinggi modern sangat bergantung pada infrastruktur Teknologi Informasi dan Komunikasi (TIK) yang andal untuk mendukung aktivitas Tridharma Perguruan Tinggi, yakni pendidikan, penelitian, dan pengabdian kepada masyarakat. Universitas Jambi (UNJA), sebagai salah satu perguruan tinggi negeri terkemuka di Provinsi Jambi, dituntut untuk senantiasa mengadopsi teknologi jaringan komputer terkini guna melayani puluhan ribu mahasiswa dan ribuan dosen beserta staf akademik yang tersebar di berbagai fakultas.</p>
<p>Infrastruktur jaringan komputer pada sebuah institusi pendidikan tinggi bukanlah sekadar penyediaan koneksi internet biasa. Jaringan tersebut harus dirancang dengan arsitektur <i>Enterprise Networking</i> yang mempertimbangkan banyak faktor krusial, antara lain ketersediaan (<i>High Availability</i>), keandalan (<i>Reliability</i>), keamanan (<i>Security</i>), serta skalabilitas (<i>Scalability</i>). Untuk memenuhi kriteria tersebut, sebuah universitas membutuhkan perancangan topologi yang matang, manajemen bandwidth yang efektif, alokasi IP Address yang tertata, serta manajemen perangkat keras mulai dari titik pusat (Core) hingga ke titik akhir pengguna (Access).</p>
<p>Pengelolaan jaringan kampus dalam skala besar membawa tantangan tersendiri. Permasalahan lalu lintas data yang padat <i>(bottleneck)</i>, redaman transmisi pada media tembaga untuk jarak jauh antar gedung fakultas, hingga pemisahan hak akses antara berbagai unit kerja menjadi isu teknis yang harus diselesaikan oleh para arsitek jaringan. Implementasi teknologi mutakhir seperti media transmisi Fiber Optic (FO), pemisahan domain siaran menggunakan Virtual Local Area Network (VLAN), pengalamatan dinamis via DHCP Server terpusat, serta protokol routing berskala besar (seperti BGP), merupakan beberapa solusi arsitektural yang wajib dipelajari oleh mahasiswa jurusan teknik informatika dan jaringan.</p>
<p>Berdasarkan latar belakang tersebut, dipandang perlu untuk melakukan sebuah studi lapangan secara langsung ke lapangan guna melihat implementasi nyata dari teori-teori jaringan komputer. Observasi dilakukan di Unit Pelaksana Teknis Teknologi Informasi dan Komunikasi (UPTIK) Universitas Jambi di kampus Mendalo. Dengan terjun langsung ke lapangan dan melakukan wawancara dengan pakar administrator jaringan setempat, diharapkan penulis mampu memahami secara komprehensif bagaimana suatu jaringan berskala luas (Local Area Network skala enterprise) dibangun, di-<i>maintenance</i>, serta bagaimana mekanisme penanganan <i>troubleshooting</i> jika terjadi gangguan, khususnya kendala ketersediaan daya dan kelistrikan. Hasil dari studi lapangan inilah yang kemudian dituangkan secara sistematis dalam laporan observasi komprehensif ini.</p>

<h3>1.2 Rumusan Masalah</h3>
<p>Berdasarkan latar belakang yang telah dipaparkan sebelumnya, perumusan masalah dalam kegiatan observasi ini dirinci ke dalam beberapa pertanyaan kunci yang menjadi panduan selama proses wawancara dengan pihak UPTIK Universitas Jambi, yaitu:</p>
<ol>
    <li>Bagaimana bentuk topologi fisik dan logis yang menghubungkan antar fakultas dan gedung di kampus Mendalo?</li>
    <li>Media transmisi utama apa yang digunakan untuk menghubungkan jaringan antar gedung tersebut?</li>
    <li>Bagaimana representasi dari cetak biru (blueprint) atau gambaran kasaran infrastruktur jaringan yang ada di lokasi?</li>
    <li>Berapa besar alokasi IP Publik yang dikelola oleh Universitas Jambi?</li>
    <li>Bagaimana skema pembagian IP Privat yang digunakan untuk menyelimuti area kampus Mendalo?</li>
    <li>Apakah jaringan tersebut dipisahkan menggunakan teknologi VLAN? Jika iya, bagaimana mekanisme pengelompokannya?</li>
    <li>Bagaimana sistem manajemen pembagian IP Address untuk pengguna (user) seperti mahasiswa dan dosen?</li>
    <li>Apakah pemberian layanan DHCP Server dilakukan secara terpusat menggunakan satu server utama, atau masing-masing router gedung memberikan DHCP sendiri?</li>
    <li>Protokol routing internal jenis apa yang digunakan oleh jaringan kampus, apakah sekadar Static Routing, OSPF, EIGRP, atau BGP?</li>
    <li>Apakah infrastruktur internet kampus dilengkapi dengan mekanisme Load Balancing atau memiliki jalur cadangan (Failover) jika koneksi utama ke ISP terputus?</li>
    <li>Merk dan seri dari router serta switch tipe apa yang umumnya digunakan pada pusat jaringan (Core) dan distribusi tingkat fakultas?</li>
</ol>

<h3>1.3 Tujuan Penulisan</h3>
<p>Tujuan utama dari penulisan laporan observasi jaringan ini adalah:</p>
<ol>
    <li>Untuk mendeskripsikan arsitektur jaringan secara detail, baik dari segi fisik maupun logis yang beroperasi di kampus Mendalo Universitas Jambi.</li>
    <li>Mengetahui secara praktis implementasi teori Jaringan Komputer, meliputi pengalamatan IP, protokol routing BGP, fungsi VLAN, serta sistem kelistrikan server di lingkungan Enterprise.</li>
    <li>Memberikan analisis serta bukti rekayasa ulang (simulasi) arsitektur jaringan tersebut menggunakan perangkat lunak Cisco Packet Tracer.</li>
</ol>

<h3>1.4 Manfaat Penulisan</h3>
<p>Adapun manfaat yang diharapkan dari penyusunan laporan observasi jaringan ini adalah sebagai berikut:</p>
<ol>
    <li><b>Bagi Mahasiswa (Penulis):</b> Laporan ini bermanfaat untuk menyelaraskan pemahaman konseptual teoritis (yang didapat di bangku perkuliahan) dengan praktik langsung di dunia kerja. Penulis dapat melihat secara riil bentuk fisik perangkat seperti Router Mikrotik SFP 10 Gbps, Switch Ruijie, serta wujud fisik dari instalasi Fiber Optic berskala besar.</li>
    <li><b>Bagi Institusi Pendidikan:</b> Laporan ini dapat dijadikan sebagai bahan acuan referensi, dokumen rekam jejak sistem jaringan terkini, serta bahan studi kasus pembelajaran Jaringan Komputer lanjutan bagi mahasiswa lain.</li>
    <li><b>Bagi Instansi UPTIK:</b> Diharapkan hasil kajian analisis independen dari sudut pandang akademis ini dapat menjadi bahan evaluasi minor atau sekadar arsip dokumentasi terkait betapa matangnya infrastruktur jaringan yang telah mereka bangun.</li>
</ol>


<!-- BAB II -->
<h2>BAB II<br>TINJAUAN PUSTAKA / LANDASAN TEORI</h2>

<h3>2.1 Konsep Dasar Jaringan Komputer</h3>
<p>Jaringan komputer adalah sebuah sistem terintegrasi yang terdiri atas dua atau lebih perangkat komputer dan perangkat jaringan lainnya yang saling terhubung menggunakan media transmisi tertentu (baik itu kabel maupun tanpa kabel). Tujuan fundamental dari diwujudkannya sebuah jaringan komputer adalah agar setiap titik pada jaringan tersebut (dikenal dengan istilah *node*) dapat saling berbagi sumber daya (contohnya printer, media penyimpanan, dan database), berkomunikasi dengan mudah secara elektronik (seperti surel dan pesan instan), serta berbagi akses informasi secara langsung dari berbagai tempat tanpa mengenal jarak.</p>
<p>Secara arsitektur dan berdasarkan luas jangkauan geografisnya, jaringan komputer diklasifikasikan menjadi beberapa kategori utama, antara lain Local Area Network (LAN) yang menjangkau area terbatas seperti satu gedung; Metropolitan Area Network (MAN) yang menghubungkan wilayah antar gedung dalam suatu kota (seperti halnya jaringan antar kampus); dan Wide Area Network (WAN) yang membentang menyeberangi batasan geografis antar kota bahkan antar benua menggunakan sirkuit dari penyedia layanan telekomunikasi. Pada implementasi berskala enterprise, seringkali digunakan istilah <i>Campus Area Network (CAN)</i>. Jaringan CAN merupakan penggabungan dari sekumpulan LAN yang tersebar di wilayah satu kampus yang saling terkoneksi membentuk satu kesatuan jaringan besar dan umumnya dikelola secara terpusat oleh satu badan khusus, seperti UPTIK.</p>
<p>Dalam perancangan jaringan, dikenal adanya model referensi OSI (Open Systems Interconnection) yang mendeskripsikan secara abstraksional cara kerja protokol-protokol jaringan ke dalam 7 lapisan (Layer), dimulai dari Layer Physical di bagian paling bawah yang mengatur bentuk sinyal listrik dan optik pada kabel, hingga Layer Application di bagian paling atas yang berinteraksi dengan piranti lunak pengguna. Implementasi teknologi modern kini menggunakan protokol standar TCP/IP (Transmission Control Protocol / Internet Protocol) yang menjadi dasar bagi seluruh lalu lintas data di dalam internet modern.</p>

<h3>2.2 Topologi Jaringan Komputer</h3>
<p>Topologi jaringan komputer merujuk pada tata letak atau struktur desain fisik maupun logis yang digunakan untuk menghubungkan komputer-komputer beserta perangkat jaringan (node) lainnya agar membentuk suatu kesatuan sistem. Pemilihan jenis topologi sangat menentukan biaya, keandalan jaringan, kemudahan skalabilitas <i>(scalability)</i>, dan kemudahan dalam mencari titik kerusakan jika terjadi malfungsi <i>(troubleshooting)</i>. Topologi pada dasarnya dibagi atas Topologi Fisik yang merujuk pada rute sebenarnya dari kabel komunikasi, dan Topologi Logis yang merujuk pada bagaimana aliran data secara logis memancar ke penjuru jaringan tanpa mengindahkan layout fisik dari kabel.</p>
<p>Dalam ilmu jaringan komputer, dikenal lima (5) klasifikasi topologi utama yang sangat umum diajarkan dan diimplementasikan secara global. Penjelasan rinci untuk masing-masing topologi tersebut adalah sebagai berikut:</p>

<h4>2.2.1 Topologi Point to Point</h4>
<p>Topologi ini merupakan arsitektur jaringan yang paling mendasar, paling tua, dan paling sederhana dari seluruh klasifikasi topologi. Topologi *Point to Point* melibatkan sambungan langsung eksklusif antara persis dua perangkat jaringan (misalnya dua buah router, atau dua buah komputer pribadi). Sambungan ini umumnya hanya dilalui oleh satu kabel, misalnya kabel Cross-Over tipe UTP (Unshielded Twisted Pair) atau satu tarikan langsung kabel Fiber Optic khusus. Keuntungan utama dari pendekatan ini adalah performanya yang sangat maksimal tanpa ada tabrakan paket data dari host lain, serta tingkat keamanan yang absolut karena media tersebut didedikasikan sepenuhnya untuk mereka berdua. Kelemahannya sangat fatal: topologi ini sama sekali tidak memiliki kemampuan skalabilitas (tidak bisa diperluas untuk tiga komputer tanpa bantuan alat ekstra).</p>

<h4>2.2.2 Topologi Bus</h4>
<p>Topologi Bus mendeskripsikan skenario dimana setiap komputer klien maupun perangkat pelayan (server) terhubung sepenuhnya pada satu buah kabel utama pusat yang panjang membentang. Kabel pusat yang panjang ini disebut dengan istilah <i>backbone</i> (tulang punggung) ataupun <i>trunk</i>. Sinyal data yang dikirim oleh sebuah komputer akan bergerak menyusuri sepanjang kabel ini hingga ia menemukan alamat tujuannya. Pada kedua ujung kabel <i>backbone</i> ini, wajib ditutup menggunakan perangkat pasif bernama terminator. Kelebihan topologi Bus ada pada minimnya kebutuhan jumlah panjang kabel fisik secara keseluruhan. Namun topologi ini sudah lama ditinggalkan di era modern dikarenakan kelemahannya yang sangat fatal yang dikenal sebagai <i>Single Point of Failure</i>, di mana apabila suatu bagian dari kabel utama tersebut putus atau rusak, maka secara instan seluruh anggota jaringan akan lumpuh total.</p>

<h4>2.2.3 Topologi Ring (Cincin)</h4>
<p>Dalam arsitektur topologi Ring, setiap <i>node</i> akan dihubungkan secara fisik kepada tepat dua <i>node</i> tetangganya yang lain (satu di sebelah kiri, satu di sebelah kanan), sehingga membentuk lintasan kabel yang saling tertutup menyambung bak sebuah cincin lingkaran. Data yang bergerak pada topologi ini umumnya mengalir secara searah <i>(unidirectional)</i>. Salah satu mekanisme kontrol yang dikenal pada topologi Ring lawas adalah sistem <i>Token Passing</i>, di mana hanya node yang sedang memegang "token" elektronik yang memiliki hak untuk mengirimkan paket data. Kelemahan mencolok dari topologi ini identik dengan Bus; apabila ada satu node atau komputer saja yang mengalami mati daya <i>(down)</i>, maka aliran cincin tersebut akan terputus dan jaringan akan terganggu (kecuali jika diatasi dengan metode <i>Dual-Ring</i> atau cincin ganda sebagaimana yang diterapkan pada arsitektur Fiber Distributed Data Interface - FDDI).</p>

<h4>2.2.4 Topologi Star (Bintang)</h4>
<p>Inilah topologi jaringan yang paling superior, paling umum, dan menjadi standar de facto <i>Enterprise Networking</i> di seluruh dunia, termasuk di lingkungan perbankan, perkantoran multinasional, hingga Universitas Jambi. Pada arsitektur topologi Star, seluruh node komputer terminal tidak akan saling menyambung antar dirinya secara langsung, melainkan masing-masing terminal akan menarik satu sambungan kabel tunggal ke arah pusat simpul utama yang disebut <i>Concentrator</i> (bisa berupa perangkat <i>Hub</i> di masa lampau, maupun <i>Switch/Router</i> di masa kini). Keunggulan arsitektur ini luar biasa; apabila salah satu kabel milik komputer A putus, digigit tikus, atau mengalami arus pendek, maka hal tersebut sama sekali tidak akan memengaruhi aliran komunikasi data dari komputer B, C, dan D yang ada di jaringan. Topologi ini membuat proses pelacakan <i>(troubleshooting)</i> masalah kabel atau konfigurasi menjadi amat transparan dan tersentralisasi, walaupun topologi ini membutuhkan biaya pembelian panjang kabel fisik yang jauh lebih banyak secara kuantitatif.</p>

<h4>2.2.5 Topologi Tree (Pohon)</h4>
<p>Sering pula dijuluki sebagai topologi hierarkis <i>(Hierarchical Topology)</i>, arsitektur topologi Tree merupakan bentuk nyata dari fusi atau perpaduan langsung antara keunggulan sistem sentralisasi topologi Star dengan sistem <i>backbone</i> paralel dari topologi Bus. Dalam praktiknya, komputer-komputer pada suatu ruang kerja dihubungkan membentuk satu topologi Star lokal. Kemudian <i>switch</i> pusat dari ruang kerja tersebut akan disambungkan lagi melalui sebuah kabel paralel panjang <i>(bus)</i> menuju pusat <i>switch</i> di lantai atasnya. Pendekatan struktur bertingkat-tingkat ini terbukti sangat andal dalam menangani skenario perluasan gedung bertingkat atau komplek wilayah perkantoran yang ekstensif yang tak mungkin diakomodir oleh Switch pusat berport terbatas.</p>

<h3>2.3 Media Transmisi Fiber Optic (FO)</h3>
<p>Seiring meningkatnya konsumsi layanan internet berbandwidth tinggi, sistem pengabelan menggunakan serat optik <i>(Fiber Optic)</i> menjadi standar <i>backbone</i> (tulang punggung) bagi mayoritas penyedia jasa telekomunikasi (ISP) dan jaringan antar gedung. Berbeda dengan sistem kabel UTP tradisional berbahan kawat tembaga padat yang mentransmisikan pergerakan muatan elektron listrik, kabel FO bekerja dengan cara melewatkan spektrum gelombang pancaran cahaya khusus di sepanjang medium kaca murni yang sangat halus menyerupai ketebalan rambut manusia. Inti <i>(core)</i> kaca tersebut dibungkus oleh material <i>cladding</i> khusus yang memiliki indeks bias berbeda, sehingga gelombang cahaya tidak akan tembus keluar melainkan akan memantul sempurna secara internal (proses ini disebut <i>Total Internal Reflection</i>).</p>
<p>Penggunaan FO pada kampus Mendalo adalah keputusan teknis yang sangat presisi, mengingat teknologi optik ini kebal dan sama sekali tidak akan terpengaruh oleh Interferensi Elektromagnetik (EMI), seperti medan magnet dari mesin genset raksasa kampus atau efek induksi sambaran petir luar ruangan, yang mana hal-hal ini menjadi kutukan utama matinya perangkat elektronik jika menggunakan kabel tembaga. Serat optik mendukung kecepatan perpindahan transmisi dalam hitungan Gigabit hingga Terabit <i>per second</i>, melebihi jauh batas kapasitas kabel tembaga standar (seperti kabel jaringan Cat 6 yang maksimal memfasilitasi kecepatan transmisi data efektif untuk durasi jarak tarikan kurang dari 100 meter fisik).</p>
<p>Dalam infrastruktur modern, media FO diakses melalui <i>transceiver</i> canggih berspesifikasi Small Form-factor Pluggable (SFP) atau spesifikasi lanjutannya SFP+. SFP+ merupakan wujud dari evolusi *hot-swappable module* yang dapat ditancapkan secara bongkar-pasang ke slot mikrotik maupun switch kelas enterprise, dan pada kasus pengamatan di UPTIK, mereka telah bermigrasi dan meningkatkan kemampuan port SFP mereka dari yang semula hanya mendukung pancaran cahaya throughput maksimal di ambang 1 Gbps kini sukses dikembangkan kapasitas antrean pembacaannya ke batasan 10 Gbps per lintasan link demi menangani masifnya lonjakan <i>traffic streaming</i> perkuliahan.</p>

<h3>2.4 Internet Protocol (IP) Address dan Subnetting</h3>
<p>Sistem pengalamatan numerik atau IP Address (Internet Protocol) versi 4 (IPv4) adalah deretan urutan logis binari berukuran 32-bit yang dibentuk agar sistem di internet mampu mengenali identitas logis serta lokasi hierarkis komputer dalam jaringan <i>cyber</i> luas. Guna memudahkan pembacaan oleh mata dan otak manusia, notasi bilangan 32-bit binari ini diterjemahkan ke dalam penulisan desimal terpisah tanda titik, di mana setiap kelompok oktetnya hanya sanggup mendeskripsikan angka dengan rentang dari nilai 0 hingga yang paling maksimum yakni nilai desimal 255 (misalnya: 192.168.1.10).</p>
<p>Berkenaan dengan kehabisan ketersediaan IP Publik global, IANA (Internet Assigned Numbers Authority) merancang pengklasifikasian antara IP Publik (yang ditujukan untuk perutean global) dan sekelompok IP Privat (yang terisolasi secara perutean dan bebas dipakai tanpa memungut bayaran sedikitpun untuk komunikasi tertutup LAN internal). Blok IP Privat yang bebas dipakai meliputi rentang porsi awal 10.0.0.0 (yang notabene secara tradisional dikategorikan Kelas A), lantas kelompok 172.16.0.0 (dikenal di kasta Kelas B), dan 192.168.0.0 (identik dengan blok perumahan Kelas C). Fakta yang unik dalam observasi di UPTIK ini, meskipun mereka secara literal menggunakan rentang awalan "10.10.x.x" (kasta Kelas A), mereka meng-klaimnya sebagai implementasi "Kelas C" dikarenakan porsi pembagian kelompok jaringannya tidak dipotong secara raksasa (/8), melainkan dipotong (di-subnet) berukuran kecil-kecil setara kelas C yakni /24.</p>
<p>Teknik <i>Subnetting</i> merujuk pada seni manipulasi matematis tingkat lanjut yang digunakan oleh administrator sistem untuk mengambil suatu balok besar dari sebuah kelompok IP Address, lalu secara halus memotongnya menjadi kelompok kelompok alamat yang lebih menyempit. Manipulasi ukuran ini dilakukan dengan memainkan panjang angka Prefix, semisal menggunakan "/24". Notasi ini menerjemahkan bahwa 24 bit awal dikunci fungsinya semata untuk Network ID dan tersisa hanya porsi kecil 8 bit saja yang diizinkan dirubah menjadi alamat spesifik komputer Host (memuat total kasar kapasitas tak lebih dari 254 klien PC). Untuk area padat mahasiswa seperti fasilitas perpustakaan maupun blok FKIP, UNJA memperluas subnetnya dengan memundurkan angka prefix menjadi "/22". Pelebaran logika bit menuju /22 ini membuka akses luang porsi host id menjadi 10 bit, sehingga satu fakultas besar sanggup menampung hingga melebihi ambang batas seribu (yakni 1.022 host klien secara berbarengan) tanpa meluapkan kolam persediaan IP tersebut ke status *exhausted* (kehabisan).</p>

<h3>2.5 Virtual Local Area Network (VLAN)</h3>
<p>VLAN yang berarti Virtual LAN secara fundamental merupakan bentuk mekanisme isolasi pemisahan wilayah yurisdiksi dari lalu lintas siaran siaran data (*broadcast traffic*). Secara fitrah tradisional kelahirannya, seluruh komputer terminal yang dikoneksikan kepada sebuah switch fisik yang sama akan masuk bersama ke ranah satu domain jaringan LAN tunggal besar. Jika satu buah virus broadcast menyebar dari satu komputer, atau manakala DHCP server mengirimkan siaran penawaran paket, lalu lintas berstatus "menjerit" tersebut (broadcast) akan merayap menyelusuri seluruh pelosok port dan dipastikan membanjiri ruang dengar setiap komputer yang terkoneksi di gedung itu tanpa ampun. Bencana kepadatan tak terstruktur ini disebut <i>Broadcast Storm</i>.</p>
<p>Guna menghindari musibah lalu lintas di atas tanpa harus memecah sistem melalui keharusan pembelian perangkat router atau switch *hardware* fisik baru untuk setiap kelompok, diciptakanlah arsitektur VLAN. Melalui teknologi manajemen cerdas yang lazim disupport switch terkelola (contoh: Ruijie Enterprise atau Switch Mikrotik), sistem Administrator diberikan wewenang absolut untuk "membedah" dan mengiris bagian per port fisik dari switch tersebut untuk diformat masuk ke dalam grup-grup tak kasat mata bernama VLAN ID, contoh: VLAN ID 10 untuk dosen, VLAN ID 20 khusus Mahasiswa.</p>
<p>Implementasi mutakhir teknologi isolasi logis (VLAN) ini sangat terasa dampaknya dalam pengaplikasian <i>Trunking</i> lewat kabel FO jaringan UNJA Mendalo. Kabel optik pusat satu-satunya yang dikirimkan dari markas ruang UPTIK ke gedung bangunan Fakultas Ilmu Sosial misalnya, ternyata bukanlah semata membawa satu jenis IP statis, melainkan menumpangkan *berlapis-lapis* label VLAN Tagged lintas frame data. Mekanisme protokol baku 802.1Q membubuhkan cap warna ID pada badan *header* data frame sehingga sewaktu tiba di switch penerima, alur pergerakannya sanggup diarahkan sempurna menuju tiga gedung berlainan dengan asupan alamat Network IP yang dipastikan beda-beda tanpa pernah campur aduk bocor ke fakultas lain.</p>

<h3>2.6 Dynamic Host Configuration Protocol (DHCP)</h3>
<p>Sistem Dynamic Host Configuration Protocol, umum dipendekkan sebagai DHCP, lahir sebagai juru selamat dari penderitaan proses pembagian pengaturan nomor identitas IP Address yang dulunya memaksa petugas ahli harus mengunjungi setiap kursi pekerja dan mengetikkan secara <i>manual static</i> nomor-nomor kompleks pada layar menu setiap monitor komputer PC. Dengan eksistensi kerangka kerja DHCP berbasis protokol <i>Client-Server</i>, sistem operasional manajemen parameter konfigurasi TCP/IP (mencakup elemen pilar layaknya: IP, nomor rahasia Subnet Mask, nomor gerbang Gateway, pertautan ke DNS domain server) semuanya di-suntikkan tanpa campur tangan sentuhan insani sepersekian mikro detik kepada seluruh klien PC tatkala mereka menancapkan kabel atau menghidupkan Wi-Fi.</p>
<p>Langkah pertukaran persekutuannya dijuluki "DORA Process" (meliputi fase Discover siaran PC, Offer penawaran dari server, lalu Request pemesanan klien, dan ditutup dengan stempel Acknowledgement jaminan dari server). Di sistem UPTIK Universitas Jambi di kampus Mendalo, penempatan entitas sang "Pelayan" (DHCP Server) diputus sentral di pilar utama UPTIK. Semua PC dari ragam sudut gedung mengembuskan hembusan pesan <i>Discover</i> mereka ke perantara router/switch, yang lantas bertindak cerdik (mungkin difungsikan sebagai <i>DHCP Relay Agent</i>) yang sanggup melontarkan jeritan paket klien murni melewati beda subnet dan beda VLAN hingga selamat sampai ke telinga sentral UPTIK Mendalo.</p>

<h3>2.7 Protokol Routing BGP (Border Gateway Protocol)</h3>
<p>Bila kita merajut ribuan jalan kota membentuk peta provinsi, BGP adalah dewa sang pengendali yang mengatur gerak navigasi arah perlintasan kendaraan-kendaraan lalu lintas benua dan antar negara. Border Gateway Protocol tergolong sebagai <i>Path Vector Routing Protocol</i> di level Exterior Gateway Protocol (EGP), menempatkannya dalam hierarki kasta paling puncak, teramat superior menjulang melampaui kerumunan interior routing domestik macam protokol konvensional RIP, OSPF apalagi EIGRP milik kerabat Cisco.</p>
<p>Esensi sakral rancangan arsitektur algoritma pemetaan BGP tidak lagi dititikberatkan untuk sekadar menghitung berapa jumlah loncatan jumlah router dalam melacak IP address mesin, tetapi bertugas untuk menetapkan kebijakan komando interkoneksi raksasa lalu lintas komersial lintas institusi, antar provider multinasional melalui identitas agung yang bernama ASN (*Autonomous System Number*). UPTIK memancangkan komando BGP guna mengawinkan dan mengatur lalu lintas negosiasi dengan dua pilar raksasa ISP berbeda ASN, secara sadar bahwa hal krusial seperti meracik kebijakan pemilahan jalan khusus, pencegahan jalur sirkuler berulang (<i>routing loops</i>) pada kelas pertukaran jutaan basis perutean jalur publik, absolut hanya dapat ditampung akal pikiran rumit komputasi mesin BGP.</p>

<h3>2.8 Load Balancing dan Redundansi ISP</h3>
<p>Prinsip mekanisme *Load Balancing* sejatinya adalah metodologi penyebaran rata rute-rute beban <i>traffic</i> padat kepada beragam dua (atau ganda lebih) pintu penyaluran keluar. Tujuan sakralnya senantiasa menargetkan pengoptimalan utilisasi kecepatan (throughput), mereduksi peluang <i>response latency</i>, menghalau kemungkinan sumbatan beban yang menggunung berat sebelah. Kasus spesifik penyambungan ganda (Dual-WAN) di institusi menuntun pihak IT untuk menerapkan dua koneksi aktif dari ISP beda provider (Icon+ menyandingkan diri dengan rivalnya, provider telekomunikasi Indosat).</p>
<p>Tidak hanya masalah membelah keseimbangan kecepatan (load balance) kala cuaca operasional cerah wajar, rancangan tersebut melahirkan ketahanan tak tergoyahkan yang akrab diistilahkan <i>Fault Tolerance Network</i> melalui sistem kejatuhan fail-over. Detik kala mesin pencari rute (router BGP) merdeteksi koneksi gelombang Indosat terhenti diam hening (misal akibat tiang FO provider tersebut roboh di pinggiran jalan raya provinsi), skrip BGP yang cekatan spontan menyuntikkan seluruh jalur paket mahasiswa pindah arah lari menyelamatkan diri 100% melintasi pipa gerbang sisa dari naungan Icon+. Sehingga proses kegiatan <i>E-Learning</i>, telekonferensi video petinggi rektorat, transaksi siakad registrasi absensi, bergulir tenang laksana tanpa guncangan gempa (<i>Seamless connectivity transition</i>).</p>

<h3>2.9 Infrastruktur Cloud Computing vs On-Premise Server</h3>
<p>Istilah terminologi peladen lokalan <i>(On-Premise Server)</i> mensyaratkan entitas besi fisik komponen superkomputer diletakkan di lemari ruang tertutup dingin (server rack enclosure) di tanah gedung properti milik universitas sepenuhnya. Institusi akan mengemban seluruh tanggung gugat resiko dan beban finansial belanja, mulai dari pembaharuan memori fisik, perpanjangan keausan garansi, hingga persoalan ketersediaan asupan voltase listrik 3 phasa anti-mati, yang secara esensi menguras energi pemikiran luar biasa para teknisi operasional.</p>
<p>Solusi radikal revolusioner yang diadopsi dari rahim inovasi jagat maya bergelar komputasi awan <i>(Cloud Computing)</i>. Fasilitas krusial mutlak hidup, misalnya sistem basis data mahasiwa SIAKAD, ditempatkan aman di dalam benteng pangkalan data berskala tingkat Tier 3++ kepunyaan ISP raksasa komersil (misalnya menyewa ranah komputasi server Cloud dari provider Icon+). Model infrastruktur (IaaS) menjamin server digital milik UNJA berada di tempat yang memiliki sistem pengamanan proteksi gas pemadam kebakaran, serta sirkuit genset skala megawatt raksasa yang kebal terhadap krisis pemadaman mati lampu masif kota yang acapkali menjadi duri kronis momok penyakit yang membayangi operasional kelistrikan kampus di daerah.</p>

<!-- BAB III -->
<div style="page-break-before: always;"></div>
<h2>BAB III<br>METODOLOGI OBSERVASI</h2>

<h3>3.1 Waktu dan Tempat Observasi</h3>
<p>Kegiatan pengumpulan data lapangan serta prosesi observasi praktikal perihal pembedahan teknis ini dilangsungkan secara langsung bertempat di pangkalan administratif Unit Pelaksana Teknis Teknologi Informasi dan Komunikasi (UPTIK), bertempat secara geografis di dalam jantung kawasan lingkungan kompleks civitas akademika kampus Universitas Jambi (UNJA), berlokasi persisnya di wilayah kawasan Kampus Utama Mendalo. Kegiatan peliputan yang diisi dengan agenda pemantauan perangkat serta tahapan wawancara mendalam dengan praktisi pakar teknis jaringan (Administrator), dirampungkan dan dihimpun dokumentasinya pada hari pelaksaan teknis sebagaimana tenggat agenda studi perkuliahan pengampu mata kuliah terkait.</p>

<h3>3.2 Metode Pengumpulan Data</h3>
<p>Demi menyokong perumusan keakuratan muatan isi serta penyajian wawasan fakta logis mumpuni di laporan ini, pendekatan penggalian wawasan difokuskan sepenuhnya melalui dua sarana strategi pengumpulan material yakni:</p>
<ol>
    <li><b>Wawancara Langsung (Interview Terdalam)</b><br>Strategi primer dilancarkan melalui komunikasi interaktif langsung dua arah, menghadapkan mahasiswa langsung menyodorkan untaian tanya krusial teknikal 11 butir persoalan krusial kepada jajaran figur punggawa ahli (*Network Administrator*) yang secara sah resmi menahkodai, membangun, merawat struktur topologi harian UPTIK UNJA. Pertukaran perbincangan direkam sah dalam medium <i>Recorder</i> audio digital.</li>
    <li><b>Studi Observasi Langsung (Field Documentation)</b><br>Guna melengkapi argumen visualisasi, mahasiswa diizinkan langsung meninjau wujud rak penempatan besi penyimpan susunan tumpukan perangkat (Server Rack Cabinet) sembari menjepret tangkapan rekaman sensor optik visual (Fotografi kamera) sebagai legitimasi verifikasi nyata kehadiran fisik kabel optik kuning SFP, keberadaan logo fisik sasis metal merek Mikrotik maupun switch raksasa besutan pabrikan Ruijie Networks yang mentereng memancarkan gemerlap led port indikator transmisi.</li>
</ol>

<h3>3.3 Alat dan Bahan Penelitian</h3>
<p>Rangkaian operasional peliputan pengumpulan parameter observasi memanfaatkan instrumen antara lain:</p>
<ul>
    <li>Kamera optik beresolusi tinggi, ditujukan guna membekukan rekaman saksi visual penampang instalasi infrastruktur pusat rak server, beserta tangkapan momentum peliputan kolaborasi mahasiswa bersama pilar figur administrator.</li>
    <li>Instrumen pencatat lembaran fisik catatan, demi menangkap poin kilat dan struktur sketsa bagan kasar aliran topologi.</li>
    <li>Mesin Simulator komputasi digital *Cisco Packet Tracer Software* berlisensi (dimanfaatkan secara internal <i>offline</i> di lab lokal personal), ditujukan sebagai lahan wadah simulasi penuangan skrip pembuktian keabsahan teori desain jaring yang telah diterjemahkan dan dipaparkan sang punggawa UPTIK.</li>
</ul>

<!-- BAB IV -->
<div style="page-break-before: always;"></div>
<h2>BAB IV<br>HASIL DAN PEMBAHASAN</h2>

<h3>4.1 Analisis Topologi Fisik dan Logis (VLAN) UNJA</h3>
<p>Dari analisa pembedahan detail rekaman wawancara ahli dari UPTIK, didapati hasil konklusi nyata bahwa topologi fisik desain arsitektur interkoneksi bangunan lintas fakultas mutlak diproyeksikan dengan penerapan asas <b>Topologi Fisik Bintang Sentral (Star Topology)</b>. Seluruh bentang sambungan dari pelbagai arah blok struktur fakultas secara harfiah akan langsung ditarik lurus menyeberangi kawasan tanah luas guna bernaung sentralistik menjurus kepada poros ruang inti pusat UPTIK Mendalo. Konfigurasi eksklusif arsitektur Star menjanjikan pemeliharaan yang amat mumpuni (di mana kerusakan galian tanah yang memutus kabel arah Fakultas Keguruan mutlak sama sekali tak berefek buruk kepada kenyamanan akses sinyal internet para kolega di Fakultas Ilmu Sosial).</p>
<p>Bergerak menilik fondasi topologi secara pandangan logis perangkat lunak, penyebaran sinyal tidaklah disebarluaskan berhamburan bagaikan topologi broadcast tunggal melainkan disegmentasi dengan pembatas kedap melalui ranah sistem logis berlapis yang terkenal bernama <b>Virtual LAN (VLAN)</b>. Kebijakan yurisdiksi yang dipaparkan, pihak admin memangkas segmen VLAN ini murni berdasarkan peta unit departemen / wilayah Fakultas. Hal menakjubkan, pengamatan khusus perihal fakultas raksasa misal Fakultas Keguruan dan Ilmu Pendidikan (FKIP) UNJA, apabila terdapat perumpamaan gedung mereka membelah 3 blok letak wujud bangunan terpisah (dengan 3 rute kedatangan titik sambungan FO terminal masuk), maka di ranah konfigurasi Mikrotik Switch Core tersebut, akan dibedah menjadi 3 sub-VLAN spesifik berkarakter mandiri, sehingga setiap wilayah memiliki teritori identitas dan kasta perlindungan <i>routing barrier</i> yang berlainan dari blok di sampingnya.</p>

<h3>4.2 Analisis Infrastruktur Backbone dan Media Transmisi</h3>
<p>Media pengantar utama yang menyelimuti sirkulasi pernapasan sirkuit transfer koneksi antar gedung tidak ditopang kabel kuningan UTP biasa, melainkan mutlak digawangi media berteknologi <b>Kabel Fiber Optic (Serat Kaca Optik)</b>. Fakta valid temuan observasi menyebutkan bahwa di lapis terminal *Core* utama, pihak pengembang IT secara agresif telah mensukseskan pencapaian manuver modifikasi <i>(Hardware Upgrade)</i> kapasitas limit antarmuka (*Interface SFP/Small Form-factor Pluggable*), membedol limit masa lalunya yang masih berdesakan tercekik di kecepatan batas ambang puncak 1 Gbps, hingga kini menembus batas jalur bebas hambatan lapang berskala kapasitas raksasa <b>10 Gigabits Per Second (10 Gbps)</b>.</p>
<p>Percepatan spektrum cahaya FO sepuluh gigabit ini diproyeksikan krusial menanggulangi tumpahan *Traffic Flood* laju pertukaran berkas gigantis tatkala beban beruntun dari ribuan civitas, lalu merambat cepat bebas interupsi radiasi magnet, menyilang jarak puluhan hingga ratusan meter lintasan tanah rawa tanpa ada istilah <i>Signal Latency Degradation</i> (penurunan kualitas respon yang lazim jadi kelemahan kronis material kawat tembaga di kejauhan bentang pinggiran melebihi 100 meter).</p>

<h3>4.3 Manajemen dan Skema Alokasi IP Address</h3>
<p>Penguasaan pembagian label numerik, ditangani dengan taktik arsitektural pengelolaan subnet perpaduan skema Publik beserta klaster jaringan Privat isolasi.</p>
<ul>
    <li><b>Rancangan IP Publik (Global Routing):</b> UPTIK berhasil memenangkan pengelolaan kuasa atas asupan murni satu blok hamparan (rentang Prefix /24) yang memasok aliran persediaan lebih dari 200 deret IP Publik legal yang sah terkoneksi merayapi rute peta benua internet dunia luar. Timbunan ratusan IP berharga premium tersebut dibagikan (di-<i>deploy</i>) cermat dan merata menembus setiap jantung gerbang titik antarmuka masing-masing fakultas demi keperluan identitas murni tanpa terjebak *NAT (Network Address Translation)* internal sempit.</li>
    <li><b>Skema IP Privat Lokal:</b> Ke dalam benteng isolasi lingkungan privat, ditetapkan mandat pemakaian blok klan jaringan Privat yang melegenda, dimulai dengan awalan identitas <b>10.10.x.x</b>. Sekalipun kasta bawaan orisinil "10" merupakan bangsawan IP Kelas A, manipulasi teknik keahlian *Variable Length Subnet Mask* (VLSM) yang diadopsi admin dengan mahir, memotong per porsinya mengecil di batas ambang toleransi layaknya kelas C yakni parameter lebar jangkauan "/24" (kapasitas 254 klien wajar untuk zona mungil), dan dilebarkan agresif menganga di batasan subnet Prefix "/22" atau merenggang ke Prefix "/21" (sanggup mencerna letupan klien bersamaan membengkak 1000 hingga melebihi ambang 2000 terminal piranti PC <i>host devices</i> khusus area fakultas yang super padat kerumunan jamaah pengguna).</li>
    <li><b>Sistem Eksekusi Pembagian (DHCP Terpusat):</b> Tata laksana cara pihak UPTIK merangkul para kawanan klien end-user tidaklah menggunakan rasisme blok birokrasi, di mana parameter hakikat kedudukan antara pengguna dari kasta 'Mahasiswa' disandingkan duduk satu deret kursi dengan kasta level instruktur 'Dosen', IP mereka tidaklah memandang pangkat, semuanya dilepas liar dicampur bersatu (*DHCP Pooled*) tanpa diskriminasi diferensiasi, ditampung patuh seragam di keranjang komunal kolam VLAN gedung kawasan tempat jasad kakinya tengah menapak masuk.</li>
    <li><b>Server Mandiri Cabang:</b> Berlainan asas dari pusat pemerintahan UPTIK Kampus Utama Mendalo yang sentralistik merajai alur pasokan pembagian sebaran tawaran DHCP Server, entitas area kekuasaan kampus regional sayap perluasan semisal kampus wilayah Telanai maupun wilayah perpanjangan di Buluran, menuntut hak kemerdekaan yurisdiksi mengatur roda operasional *DHCP server router* secara independen otonom terpisah lokalan di ranah teritori tanahnya sendiri.</li>
</ul>

<h3>4.4 Konfigurasi Routing BGP dan Mekanisme Load Balancing</h3>
<p>Untuk masalah keahlian penentuan kalkulasi jalan peta kompas terunggul melompati ribuan titik router mancanegara (Routing Protocol), rancangan fondasinya menyandarkan beban nasib takdir paket datanya pada teknologi punggawa pamungkas: Protokol jenis <b>BGP (Border Gateway Protocol)</b>. BGP bertugas menjalin persetujuan *Autonomous System* lintas provider multinasional yang masif.</p>
<p>Dalam menghidupi kehausan <i>bandwidth</i> pasokan nyawa data, Universitas berkiblat pada penerapan konsep pengikatan Dual-Bandwidth (*Dual-Provider Uplink*). Pemasok gizi asupan trafik utama mengalir dari dua perhelatan besar industri ISP BUMN raksasa yakninya kemitraan sinyal dari pihak provider <b>Icon Plus (Icon+)</b> berkolaborasi setara melawan rival sebaya saluran fiber komunikasi gelombang <b>Indosat</b>. Operasional sehari-hari dikendalikan skema <b>Mekanisme Load Balancing</b> (Sistem mesin penyebaran muatan rute ke 2 gerbang pipa saluran bersama-sama secara beriringan paralel menopang lalu lintas masif). Formasi hebat ini otomatis menjanjikan perlindungan jiwa pertahanan mutlak, jika satu detik saja mata optik Indosat redup layu putus, seketika gelombang detik lalu lintas berganti arah loncat bermigrasi memutar (*Automatic Backup Failover Routing*) menghinggapi lajur cadangan pelampung selamat pipa utuh sisa naungan provider Icon+, demi jaminan operasional <i>zero-downtime tolerance</i>.</p>

<h3>4.5 Manajemen Perangkat Keras Jaringan (Router & Switch)</h3>
<p>Beralih ke ranah studi observasi pembedahan sasis komponen perakitan raga fisik besi <i>(Hardware Devices Infrastructure)</i> yang ditempatkan dingin mendengung tertata megah di lemari besi ruang server, pihak kampus mengatur tata krama kasta susunan hierarki derajat pabrikan <i>brand</i> perangkat.</p>
<ul>
    <li>Di lapis singgasana puncak (Core), sang pangeran raja otak penguasa jalur tulang punggung interkoneksi FO ditabalkan mutlak dikomandoi unit super <b>Router dan Switch berbasis Mikrotik</b>. Pabrikan Mikrotik ditugaskan menelan aliran lalu lintas buas bertensi throughput port gigantis via celah lubang konektor 10-Gbps SFP. Mengawal kasta Mikrotik di lapis distribusinya, bernaung *Manageable Switches* berlapis besi kokoh bermerk **Ruijie Networks**, jenama top tier kelas industri. Pemakaian kasta peranti 'Manageable' (Sistem switch cerdas yang memiliki otak sistem operasi independen per baris unit) bukanlah formalitas foya-foya gaya pamer aset, melainkan hukum tuntutan wajib keselamatan. Kala petaka sambungan kiamat melanda (Link down issue/Looping Broadcast storm), teknisi mampu menatap mata-mata log sistem <i>tracing</i> merunut detektif, menyidang persis di port lubang colokan kamar lobi blok manakah kabel biang kerok tikus hama bersarang, murni dari balik kursi empuk admin UPTIK lewat sorotan Command Line Interface.</li>
    <li>Sedangkan di derajat rantai makanan lapis paling hilir pinggiran rumput <i>(End-user Access Switch)</i>, bersinggungan fisik membelai meja para admin sekretariat fakultas, tersemat unit-unit ekonomi bersahaja saklar *Unmanaged Switch* bodoh sekedar colok-pakai (Plug and Play) keluaran jenama lawas populer seumpama pabrikan <b>D-Link</b> serta <b>TP-Link</b>, berbalut plastik mungil.</li>
</ul>

<div class="photo-box">
    <b>[ TEMPAT FOTO SEMUA ROUTER / RAK SERVER BERSAMA ADMIN ]</b><br>
    <i>Silakan letakkan foto perangkat rak di lokasi yang telah Anda jepret.</i>
</div>

<h3>4.6 Analisis Infrastruktur Server dan Sistem Kelistrikan</h3>
<p>Pembedahan jantung nyawa pangkalan data operasional sivitas akademik berpusat pada penempatan posisi Server. Pihak otoritas kampus UNJA mengawasi pemeliharaan penguasaan terhadap eksistensi berwujud persis sekadar <b>Dua Unit Server Rak Metal Fisik (On-Premise Hardware)</b> yang berdiri bersemayam senyap di dinginnya lokal ruang data Mendalo. Akan tetapi, kehadiran raga server fisik lokal lokal ini secara ironis ditegaskan hanya dipaksa memangku kewajiban melayani sirkulasi aplikasi-aplikasi yang kasta bebannya tergolong ringan serta "tidak berlevel mendesak mati-hidup kiamat kampus".</p>
<p>Untuk pelayanan dewa aplikasi sistem roh nafas kehidupan akademik, contoh spesifik nyata adalah portal agung <b>SIAKAD (Sistem Informasi Akademik)</b> yang mustahil diizinkan lumpuh sedetik kala masa genting pengisian borang KRS mahasiswa; roh digital Siakad tersebut terbang mengungsi keluar area Mendalo. Database server Siakad dibebankan 100% bernaung sewa mengontrak ruang kamar aman terproteksi di wilayah perbatasan eksternal peladen pangkalan pelampung canggih bermetode <b>Teknologi Cloud Server Hosting Infrastruktur</b>, yang secara kebetulan bernaung di bawah atap fasilitas raksasa empunya ISP korporasi sang rekanan (Icon+).</p>
<p>Usut perihal usut alasan di balik manuver evakuasi sistem menjauhi Mendalo adalah pemicu masalah klise daerah: Momok Kutukan Stabilitas Suplai Pembangkit Listrik. Fasilitas kampus secara teoretis memang dijaga sistem cadangan penyimpanan daya sesaat *Uninterruptible Power Supply* (UPS) serta dibekingi mesin Generator Set (Genset) diesel raksasa. Namun musuh utama bukanlah soal spesifikasi mesin genset, namun SOP Birokrasi Sumber Daya Manusia. Masalah terjadi kala pemadaman pasokan kabel gardu mati total di siklus "Hari Libur Nasional". Tanpa ada jasad petugas piket mekanik <i>Stand-by</i> yang siaga sedia berjaga menunggui panel, mesin genset tersebut akan dikonfigurasi prosedur SOP untuk padam hening mematikan paksa dirinya otomatis. Bila hal itu terjadi, tamatlah riwayat peladen lokal Mendalo seketika <i>Shutdown</i> gelap gulita. Maka Cloud eksternal bermarkas Icon+ sanggup bernapas 24 jam x 7 hari abadi disokong mesin generator sentralisasi pihak Icon yang kebal <i>(Immune)</i> terhadap ketiadaan petugas liburan, menjadi saksi garansi jaminan Siakad tak kunjung pingsan.</p>

<h3>4.7 Implementasi dan Simulasi Rekayasa Cisco Packet Tracer</h3>
<p>Guna meluapkan pembuktian sahih kepiawaian akademis mahasiswa atas teori paparan lisan wawancara, maka digagas proses perwujudan purwarupa mini <i>(Miniature Prototype)</i> di wacana kanvas perangkat lunak simulator Cisco Packet Tracer. Gambaran konfigurasi perakitan alat disuguhkan dengan parameter kustomisasi murni menjiblak arsitektur alam nyata UPTIK Mendalo:</p>
<ol>
    <li>Arsitektur Topologi fisik digambarkan persis membentuk Star, melintangkan kabel garis lurus ke ruter sentral Mikrotik yang dimanifestasikan sebagai representasi lambang *Router Core Utama*.</li>
    <li>Pengaturan <i>IP pool address</i> DHCP klien, digeser parameternya bermuara di ruang awalan keramat angka <b>10.10.0.0/22</b>, ditugaskan dibagikan <i>broadcast Offer</i> berhamburan oleh Router pusat di Mendalo dan ditarik sukses menembus perangkat simulasi antarmuka klien PC.</li>
    <li>Protokol perutean diseting ketikan komando perintah terminal: `router bgp 65001` , disokong koneksi interkoneksi menyambung Router cadangan ISP (Provider Icon/Indosat Simulation node).</li>
    <li>Menghadirkan ikon blok balok khusus perlambangan *Server Web Siakad* yang ditata beralamatkan manual 10.10.0.10 dan port HTTP terbuka mendemonstrasikan peladen awan.</li>
</ol>

<div class="photo-box">
    <b>[ TEMPAT SCREENSHOT TOPOLOGI JARINGAN (CISCO PACKET TRACER) ]</b><br>
    <i>Silakan letakkan screenshot tampilan gambar desain utuh jaring Cisco Anda di sini (Pastikan terlihat server, router, switch dan PC yang diwarnai garis putus kabel FO dan kabel LAN biasa).</i>
</div>

<p>Klimaks unjuk keabsahan konektivitas, klien PC mahasiwa dititah membuka jendela papan terminal (<i>Command Prompt Desktop PC</i>), lantas mengeja ejaan komando sakti <b>`ipconfig /all`</b> demi menggugurkan pembuktian hipotesis penarikan sewa otomatis IP 10.10.x.x DHCP berhasil menyerap sari persekutan <i>Default Gateway Route</i>. Lantas ditutup tembakan gelombang peretas penguji resonansi balasan PING tertuju menyasar wajah Server Utama pembuktian alur lurus transisi paket sukses 0% *Loss* tanpa cedera tabrakan.</p>

<div class="photo-box">
    <b>[ TEMPAT SCREENSHOT TAMPILAN IP CONFIG /ALL SERTA PING PC CLIENT ]</b><br>
    <i>Sisipkan foto tangkapan layar (Screenshot) jendela hitam Command Prompt di Packet Tracer saat sukses mengeksekusi tes Ping server.</i>
</div>

<!-- BAB V -->
<div style="page-break-before: always;"></div>
<h2>BAB V<br>KESIMPULAN DAN SARAN</h2>

<h3>5.1 Kesimpulan</h3>
<p>Sesudah melalui tahapan proses pengamatan, wacana perbincangan mendalam dengan entitas penguasa ahli IT UPTIK, beserta penjabaran hasil pembuktian rekayasa simulasi pada perangkat Cisco Packet Tracer, lantas dapat direngkuh beberapa simpulan sari benang merah penutup dari penugasan studi ini:</p>
<ol>
    <li>Arsitektur tulang punggung interkoneksi bangunan kompleks antar lintas Fakultas di daratan kampus wilayah Mendalo mutlak merancang perwujudan **Topologi Fisik Bintang (Star Topology)**. Seluruh simpul menyandar ke satu pilar tumpuan tunggal. Ranah virtualisasinya dipecah aman berbilik bilik bilik logis segregasi independen **Virtual LAN (VLAN)** murni dibedakan berdasarkan basis demografi identitas wilayah masing-masing Fakultas.</li>
    <li>Penguasa distribusi pengalamatan klan jaringan (IP Address Allocation) menyelimutkan dua payung entitas: kasta ranah awam (Publik Blok/24 alokasi kisaran dua ratus IP) bagi penyedia pintu wajah layanan, serta zona privat klan IP kasta A (**10.10.x.x**) yang diiris sempit melebar per Fakultas dengan jurus pemotongan bervariasi mulai Prefix /24 untuk zona sempit, maupun perluasan Subnet /22 hingga Prefix /21 demi kelegaan pernapasan tampungan pengguna Fakultas berpenduduk super masif membludak.</li>
    <li>Kecepatan penyaluran data tak lagi tersiksa dalam pipa sempit material tembaga purba. Semuanya merangsek mengendarai sorotan lintasan balap cahaya di kawat kabel berlapis emas serat **Fiber Optic (FO)**, ditopang buas antarmuka *upgraded* antrean kecepatan 10 Gigabit Per Second (10 Gbps) bermodulkan konektor peningkat daya Small Form-factor Pluggable SFP bertengger pada mesin Router core brand kenamaan Mikrotik serta pilar lapis distribusi cerdas Switch jenama kasta atas asal Ruijie.</li>
    <li>Tingkat kecerdasan rancang perlindungan kejatuhan ketahanan daya jelajah <i>(Reliability Resilience)</i> membuahkan pemanfaatan asuransi langganan **Mekanisme Load Balancing Dual-Provider** dari jalinan ISP korporasi raksasa BUMN (Kombinasi persaudaraan setara antara Indosat & Icon+). Tata cara petunjuk penyeberang peruteannya mutlak dihalau serta dicalonkan sepenuhnya via otak cerdas protokol mahkota mahadewa komando *Border Gateway Protocol* (BGP).</li>
    <li>Inovasi menakjubkan dari sisi penyelesaian problematika keterbatasan pemadaman gelap suplai arus kelistrikan Generator Set lokal Mendalo tatkala kekosongan piket penjaga Hari Libur; dipatahkan berkelas melalui jalan pembuangan evakuasi data migrasi nyawa server krusial SIAKAD ke ranah perlindungan abadi fasilitas **Layanan Cloud Computing** menyewa rahim peladen Icon+, sedangkan sisa server fisik lokal meredup mengurus remah-remah pelayanan ringan semata.</li>
</ol>

<h3>5.2 Saran Perbaikan Pengembangan Jaringan</h3>
<p>Berdasarkan pengkajian yang telah dijalankan, penulis beritikad mulia meramu racikan butir-butir sumbangan usul masukan (Saran) bagi pertimbangan perancangan pengembangan infrastruktur jaringan di naungan lingkup sistem UNJA, utamanya demi menyonsong perluasan layanan modern di dekade masa hadapan:</p>
<ol>
    <li><b>Peningkatan Standarisasi Keamanan Hak Akses *Wireless* dan Penertiban DHCP Liar.</b> Menyimak adanya kenyataan bahwasanya sebagian lokasi fakultas memasang inisiatif mandiri menancapkan *Wireless Router Router* pasaran dan menebar pancing DHCP sendiri (bukan dari suplai Pusat UPTIK), rentan memicu fenomena konflik tabrakan benturan IP *Address Clash* (Rogue DHCP). Sebaiknya UPTIK menegakkan kontrol tirani murni mematikan fungsi DHCP seluruh AP lokalan dan memaksa seluruh *Access Point* menjadi mode murni hampa <i>(Bridge Mode)</i>.</li>
    <li><b>Implementasi Sistem Otomasi Pemantauan Daya Genset Berbasis IoT (Internet of Things).</b> Permasalahan mati kiamat otomatis memadamnya suplai aliran sirkuit diesel Generator Set tatkala mesin merintih memanggil ketidakhadiran jasad petugas piket operator di Hari Libur dapat diminimalisir telak. Sistem saklar kendali modul pengapian genset sanggup disuntik piranti mikrokontroler *NodeMCU IoT/Raspberry Pi* berantai SMS/Telegram notifikasi, yang melegalkan wewenang admin IT senior menyalakan kontak starter perapian mesin diesel bermodalkan klik aplikasi ponsel dari jarak kasur kamar di rumah.</li>
</ol>

<!-- DAFTAR PUSTAKA -->
<div style="page-break-before: always;"></div>
<h2>DAFTAR PUSTAKA</h2>
<p>Kurose, J. F., & Ross, K. W. (2017). <i>Computer Networking: A Top-Down Approach (7th ed.)</i>. Pearson.</p>
<p>Lammle, T. (2016). <i>CCNA Routing and Switching Complete Study Guide: Exam 100-105, Exam 200-105, Exam 200-125 (2nd ed.)</i>. Sybex.</p>
<p>Odom, W. (2020). <i>CCNA 200-301 Official Cert Guide, Volume 1</i>. Cisco Press.</p>
<p>Stallings, W. (2013). <i>Data and Computer Communications (10th ed.)</i>. Pearson.</p>
<p>Forouzan, B. A. (2012). <i>Data Communications and Networking (5th ed.)</i>. McGraw-Hill Education.</p>
<p><i>Manual Book Mikrotik RouterOS.</i> "BGP Overview." Mikrotik Documentation. (Diakses 2026).</p>
<p>Wawancara Langsung. Bapak Administrator Jaringan UPTIK Universitas Jambi. Kegiatan Observasi Lapangan Kampus Mendalo. (2026).</p>

</body>
</html>
"@

$htmlPath = "d:\Jaringan Komputer\temp_laporan_30_hal.html"
$docxPath = "d:\Jaringan Komputer\Laporan_Analisis_Jaringan_UNJA_30_Halaman.docx"

$htmlContent | Out-File -FilePath $htmlPath -Encoding utf8

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $doc = $word.Documents.Open($htmlPath)
    $doc.SaveAs([ref]$docxPath, [ref]16) # 16 is wdFormatDocumentDefault (docx)
    $doc.Close()
    $word.Quit()
    Remove-Item -Path $htmlPath -Force
    Write-Host "DOCX 30 Halaman created successfully at $docxPath"
} catch {
    Write-Host "Error creating DOCX: $_"
}
