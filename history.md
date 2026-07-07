# History Chat & Konteks Proyek (Analisis Jaringan UNJA Mendalo)

*File ini digenerate agar agen AI di sesi obrolan (chat) selanjutnya dapat memahami seluruh konteks proyek, tugas yang telah dikerjakan, dan data yang telah dikumpulkan.*

## 1. Konteks Tugas Utama
User (mahasiswa) melakukan kunjungan observasi lapangan ke **UPTIK Universitas Jambi (UNJA) di Kampus Mendalo**. Tugas utamanya adalah:
- Menganalisis jaringan di sana (Topologi, Perangkat, IP, dll).
- Menjawab 11 pertanyaan spesifik hasil wawancara dengan pakar jaringan.
- Mengimplementasikan topologi yang sama ke dalam Cisco Packet Tracer.
- Membuat Laporan (Word) dan Presentasi (PowerPoint).

## 2. Data Hasil Observasi (Data Final)
Berikut adalah hasil rangkuman analisis dari rekaman suara dan foto catatan yang telah kita ekstrak di sesi ini:
- **Topologi:** Fisik murni menggunakan Star (sentral di UPTIK ditarik ke fakultas), secara logis dipisahkan dengan VLAN per fakultas (Contoh: FKIP punya 3 gedung, berarti ada 3 VLAN terpisah). Tidak menggunakan topologi Tree.
- **Media Transmisi:** Fiber Optic (FO).
- **Perangkat Core:** Mikrotik dengan port SFP yang baru di-upgrade dari 1 Gbps menjadi 10 Gbps. Switch manageable menggunakan Ruijie dan Mikrotik (wajib manageable agar mudah tracing error). Switch unmanaged untuk client menggunakan TP-Link/D-Link.
- **IP Publik:** Tersedia 1 Blok (sekitar 200 IP /24) yang disebar ke tiap fakultas.
- **IP Privat:** Menggunakan kelas 10.10.x.x. Subnetting bervariasi: /24 untuk area biasa, /22 atau /21 untuk area fakultas yang padat.
- **Sistem DHCP:** Mahasiswa dan Dosen tidak dibedakan IP-nya (dicampur dinamis dalam satu VLAN). DHCP Server terpusat di UPTIK Mendalo. (Cabang Telanai/Buluran punya DHCP server sendiri, begitu juga fakultas yang pasang *wireless router* mandiri).
- **Routing Protocol:** BGP (Border Gateway Protocol).
- **Load Balancing:** Menggunakan 2 ISP (Icon+ dan Indosat). Keduanya jalan bersamaan (Load Balance) dan saling mem-backup jika salah satu putus (Failover).
- **Server & Kelistrikan:** Memiliki 2 Server fisik lokal untuk beban ringan. Server krusial (seperti **SIAKAD**) diletakkan di **Cloud Icon+**. Alasan pemindahan ke Cloud: Kendala SOP Genset di kampus yang otomatis mati jika PLN padam di **hari libur** karena tidak ada petugas jaga.

## 3. Output yang Telah Dihasilkan (Selesai Dikerjakan)
AI telah membuatkan skrip PowerShell dan mengeksekusinya untuk menghasilkan file-file berikut di folder `d:\Jaringan Komputer\`:
1. `Presentasi_Analisis_Jaringan_UNJA.pptx`: Slide presentasi hasil wawancara.
2. `Laporan_Analisis_Jaringan_UNJA.docx`: Laporan standar.
3. `Laporan_Analisis_Jaringan_UNJA_Lengkap.docx`: Laporan terperinci sesuai kata demi kata rekaman.
4. `Laporan_Analisis_Jaringan_UNJA_30_Halaman.docx`: Laporan super ekspansif (format akademik, ditambah teori mendalam, spasi renggang, page breaks) agar mencapai ketebalan ~30 halaman.
5. **Cisco Packet Tracer Guide (Artifact)**: AI membuatkan script teks CLI khusus agar User bisa langsung melakukan Copy-Paste konfigurasi Router BGP, DHCP terpusat, dan IP 10.10.x.x ke perangkat di dalam `.pkt` miliknya.

## Instruksi untuk AI Selanjutnya
Jika User meminta modifikasi pada laporan, PPT, atau Packet Tracer, silakan merujuk pada **Data Hasil Observasi (Poin 2)** di atas agar jawaban dan data yang di-generate selalu konsisten dengan kondisi riil di UNJA Mendalo.
