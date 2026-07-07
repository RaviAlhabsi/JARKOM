$htmlContent = @"
<html>
<head>
<style>
body { font-family: 'Times New Roman', serif; line-height: 1.6; }
h1 { font-family: 'Arial', sans-serif; text-align: center; font-size: 18pt; margin-bottom: 0px; }
h2 { font-family: 'Arial', sans-serif; font-size: 14pt; margin-top: 20px; border-bottom: 1px solid #000; padding-bottom: 5px; }
h3 { font-family: 'Arial', sans-serif; font-size: 12pt; margin-top: 15px; }
p, li, td { font-size: 11pt; text-align: justify; }
table { border-collapse: collapse; width: 100%; margin-bottom: 20px; font-family: 'Times New Roman', serif; }
th, td { border: 1px solid black; padding: 8px; text-align: left; }
th { background-color: #f2f2f2; text-align: center; }
.photo-box { border: 2px dashed #999; padding: 40px; text-align: center; margin-bottom: 20px; background-color: #f9f9f9; color: #555; font-size: 10pt; }
</style>
</head>
<body>
<h1>LAPORAN OBSERVASI DAN ANALISIS JARINGAN KOMPUTER</h1>
<h1>UNIVERSITAS JAMBI (UNJA) - KAMPUS MENDALO</h1>
<br><br>

<h2>1. Pendahuluan</h2>
<p>Laporan ini disusun berdasarkan hasil kunjungan lapangan dan wawancara komprehensif dengan pakar jaringan (pihak administrator) dari Unit Pelaksana Teknis Teknologi Informasi dan Komunikasi (UPTIK) Universitas Jambi (UNJA) di kampus Mendalo. Tujuan dari observasi ini adalah untuk memahami secara mendalam infrastruktur jaringan berskala enterprise yang diterapkan di lingkungan universitas, meliputi struktur topologi, alokasi IP (Internet Protocol), manajemen perangkat, routing, hingga penanganan gangguan <i>(troubleshooting)</i> dan kelistrikan.</p>

<div class="photo-box">
    <b>[ TEMPAT FOTO BERSAMA PIHAK ADMIN / UPTIK ]</b><br>
    <i>Silakan ganti kotak ini dengan foto asli bersama narasumber/pihak berwenang di UPTIK.</i>
</div>

<h2>2. Analisis Jaringan Berdasarkan Hasil Wawancara (UPTIK UNJA)</h2>
<p>Berdasarkan wawancara langsung dengan pihak UPTIK, rancangan jaringan di UNJA kampus Mendalo telah dipikirkan matang dengan memprioritaskan ketersediaan <i>(availability)</i> dan kemudahan pelacakan <i>(tracing)</i>. Berikut adalah rincian teknis dari jaringan yang diterapkan:</p>

<h3>A. Topologi Fisik & Logis Serta Pemisahan VLAN</h3>
<p>Infrastruktur utama (<i>backbone</i>) antar fakultas dan gedung di kampus Mendalo murni menggunakan <b>Topologi Fisik Star</b>. Pusat dari topologi ini adalah ruang server UPTIK, di mana tarikan kabel utama menyebar secara terpusat ke setiap gedung fakultas. Media transmisi utama yang diandalkan untuk menghubungkan jaringan antar gedung adalah <b>Kabel Fiber Optic (FO)</b> karena keandalannya menempuh jarak jauh dan minim redaman dibandingkan kabel tembaga. Menurut narasumber, tidak ada penggunaan topologi Tree dalam skema utama FO ini.</p>
<p>Secara logis, lalu lintas jaringan dipisahkan menggunakan teknologi <b>VLAN (Virtual Local Area Network)</b>. Setiap fakultas atau bahkan titik gedung memiliki VLAN yang berbeda. Sebagai contoh, di Fakultas Keguruan dan Ilmu Pendidikan (FKIP) terdapat 3 titik FO yang berbeda, sehingga terdapat 3 VLAN terpisah untuk FKIP yang masing-masingnya memiliki segmen IP yang berbeda. Hal ini bertujuan untuk mengisolasi <i>broadcast domain</i> dan menjaga keamanan jaringan.</p>

<h3>B. Manajemen Alokasi IP Address dan DHCP Server</h3>
<ul>
    <li><b>Alokasi IP Publik:</b> Universitas Jambi mengelola alokasi IP Publik sebanyak 1 blok (sekitar /24), yang memberikan lebih dari 200 IP Publik. IP Publik ini dipasang secara spesifik dan disebar di masing-masing fakultas sesuai kebutuhan.</li>
    <li><b>Alokasi IP Privat:</b> IP Privat yang digunakan untuk internal kampus berbasis kelas jaringan awalan 10.10.x.x. Lebar <i>subnet mask</i> disesuaikan dengan luas cakupan dan besarnya kebutuhan fakultas. Fakultas yang luas dan menampung banyak pengguna biasanya diberikan rentang IP yang lebih besar (prefix /21 atau /22), sedangkan untuk cakupan yang lebih kecil digunakan /24.</li>
    <li><b>Sistem Pembagian IP dan DHCP:</b> Pembagian IP kepada pengguna akhir (<i>end-user</i>) dilepas murni secara dinamis melalui DHCP Server tanpa ada batasan atau pembedaan perlakuan antara dosen dan mahasiswa. Semuanya "dicampur" asalkan berada pada VLAN fakultas yang sama. Terkait letak DHCP Server, untuk kampus utama Mendalo sistemnya <b>terpusat di UPTIK</b>. Sebaliknya, kampus cabang (seperti Telanai dan Buluran) memiliki DHCP Server tersendiri. Sebagai pengecualian, jika fakultas tertentu secara mandiri memasang <i>Wireless Router</i>, maka DHCP Server menggunakan konfigurasi bawaan dari router tersebut, berbeda dengan akses poin biasa yang me-<i>relay</i> DHCP dari server pusat.</li>
</ul>

<h3>C. Mekanisme Routing, ISP, dan Load Balancing</h3>
<p>Sebagai institusi besar, kelancaran internet sangat krusial. Oleh karena itu, protokol routing internal dan eksternal kampus ini menggunakan protokol routing dinamis berskala internet, yakni <b>BGP (Border Gateway Protocol)</b>.</p>
<p>Selain itu, untuk menjaga ketersediaan layanan internet, UNJA berlangganan dua Internet Service Provider (ISP) sekaligus, yaitu <b>Icon+</b> dan <b>Indosat</b>. Jaringan UNJA menerapkan mekanisme <b>Load Balancing</b>. Pada hari dan jam sibuk normal, bandwidth dari kedua ISP tersebut digabungkan secara optimal. Namun, jika salah satu ISP mengalami gangguan atau terputus koneksinya, ISP yang satu lagi akan secara otomatis berfungsi sebagai jalur cadangan penuh (<i>failover backup</i>), memastikan internet kampus tetap menyala.</p>

<h3>D. Infrastruktur Perangkat (Router, Switch, dan Server)</h3>
<p>Pilihan perangkat di kampus telah diatur berlapis untuk menjamin manajemen yang baik:</p>
<ul>
    <li><b>Core & Backbone (Pusat):</b> Pada pusat jaringan (penerima kabel FO utama dari ISP dan penyebar ke fakultas), UPTIK menggunakan perangkat <b>Mikrotik</b>. Seiring bertambahnya kebutuhan, antarmuka port SFP FO pada Mikrotik yang dulunya berkapasitas 1 Gbps telah di-upgrade secara masif menjadi kapasitas <b>10 Gbps</b>.</li>
    <li><b>Switch Distribusi:</b> Switch pada lapis distribusi (jalur utama antar jaringan) harus berjenis <i>Manageable Switch</i>. UPTIK banyak memadukan perangkat <b>Mikrotik</b> serta enterprise switch bermerk <b>Ruijie</b>. Penggunaan switch <i>manageable</i> ini mutlak ditekankan oleh narasumber guna mempermudah pelacakan (<i>tracing</i>) jika suatu saat terjadi masalah.</li>
    <li><b>Switch Access (Klien):</b> Pada bagian paling ujung (di dalam ruangan fakultas), pihak kampus memperbolehkan penggunaan switch kelas biasa (<i>Unmanaged Switch</i>) seperti <b>TP-Link</b> dan <b>D-Link</b>.</li>
    <li><b>Infrastruktur Server & Kelistrikan:</b> Terdapat dua server fisik lokal di Mendalo yang diperuntukkan bagi sistem yang tidak mendesak. Untuk sistem vital universitas yang tidak boleh mati, seperti <b>SIAKAD</b>, servernya sengaja ditempatkan di ranah <b>Cloud</b> (menyewa Cloud Server dari Icon+). Alasan utamanya adalah <b>kendala kelistrikan</b>. Meskipun UPTIK memiliki UPS dan Genset mandiri, terkadang di hari libur jika terjadi pemadaman listrik PLN dan tidak ada petugas yang berjaga, genset akan dimatikan. Meletakkan aplikasi kritikal di Cloud memastikan SIAKAD tetap bisa diakses mahasiswa meski kampus mati listrik.</li>
</ul>

<div class="photo-box">
    <b>[ TEMPAT FOTO SEMUA ROUTER / RAK SERVER ]</b><br>
    <i>Silakan ganti kotak ini dengan foto router atau perangkat jaringan di UPTIK.</i>
</div>

<h2>3. Teori Tipe-Tipe Topologi (Sebagai Referensi)</h2>
<table>
<tr><th>Tipe Topologi</th><th>Penjelasan Konsep</th></tr>
<tr><td><b>1. Point to Point</b></td><td>Menghubungkan dua perangkat secara langsung dengan satu kabel tanpa perangkat tambahan. Koneksi eksklusif dan cepat.</td></tr>
<tr><td><b>2. Bus</b></td><td>Menggunakan satu kabel pusat (backbone) tunggal yang panjang di mana seluruh perangkat menumpang. Sangat rawan putus (<i>Single Point of Failure</i>).</td></tr>
<tr><td><b>3. Ring</b></td><td>Perangkat terhubung seperti lingkaran tertutup (cincin). Data mengalir berputar dalam satu arah tertentu melewati setiap node.</td></tr>
<tr><td><b>4. Star</b></td><td>Semua perangkat end-user atau switch fakultas ditarik ke satu titik pusat atau <i>concentrator</i>. Ini merupakan topologi andalan jaringan modern, termasuk yang murni digunakan oleh infrastruktur FO UNJA Mendalo.</td></tr>
<tr><td><b>5. Tree</b></td><td>Gabungan antara topologi Star (pada tingkatan grup/lokal) yang kemudian dihubungkan secara hierarki berpusat menggunakan backbone mirip Bus.</td></tr>
</table>

<h2>4. Konfigurasi dan Simulasi Cisco Packet Tracer</h2>
<p>Berdasarkan tuntutan tugas (mendesain topologi dan mengecek IP Address komputer), telah disiapkan rancangan simulasi dalam Cisco Packet Tracer. Rancangan ini mengadaptasi implementasi asli UNJA dengan memanfaatkan 1 Router ISP, 1 Router Core, Server Siakad tersimulasi, Manageable Switch distribusi, Switch Klien biasa, dan pengalamatan IP DHCP kelas 10.10.x.x.</p>

<div class="photo-box">
    <b>[ TEMPAT SCREENSHOT TOPOLOGI PACKET TRACER ]</b><br>
    <i>Silakan letakkan screenshot gambaran utuh topologi Cisco Packet Tracer Anda di sini.</i>
</div>

<p>Untuk membuktikan konfigurasi DHCP dan komunikasi jaringan berfungsi dengan baik, dilakukan pengujian pemanggilan IP <i>(IP Configuration)</i> dan konektivitas menggunakan perintah <b>Ping</b> pada sisi komputer klien.</p>

<div class="photo-box">
    <b>[ TEMPAT SCREENSHOT IP CONFIG /ALL ATAU PING ]</b><br>
    <i>Silakan letakkan screenshot hasil perintah ipconfig /all atau Ping dari PC di Packet Tracer.</i>
</div>

<p><b>Kesimpulan:</b><br>Hasil observasi menunjukkan bahwa Universitas Jambi telah menerapkan arsitektur jaringan tingkat lanjut dengan ketersediaan sangat tinggi (<i>High Availability</i>). Penggunaan BGP, redundansi ISP (Icon+ dan Indosat) via Load Balancing, penempatan Server krusial (Siakad) pada platform Cloud untuk mengatasi permasalahan infrastruktur kelistrikan lokal, serta distribusi bandwidth berbasis VLAN per fakultas dengan FO 10 Gbps mencerminkan standar manajemen <i>Enterprise Networking</i> yang ideal.</p>

</body>
</html>
"@

$htmlPath = "d:\Jaringan Komputer\temp_laporan_detail.html"
$docxPath = "d:\Jaringan Komputer\Laporan_Analisis_Jaringan_UNJA_Lengkap.docx"

$htmlContent | Out-File -FilePath $htmlPath -Encoding utf8

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $doc = $word.Documents.Open($htmlPath)
    $doc.SaveAs([ref]$docxPath, [ref]16) # 16 is wdFormatDocumentDefault (docx)
    $doc.Close()
    $word.Quit()
    Remove-Item -Path $htmlPath -Force
    Write-Host "DOCX created successfully at $docxPath"
} catch {
    Write-Host "Error creating DOCX: $_"
}
