Add-Type -AssemblyName Office

$pptxPath = "d:\Jaringan Komputer\Presentasi_Analisis_Jaringan_UNJA.pptx"

try {
    $ppt = New-Object -ComObject PowerPoint.Application
    # Note: With PowerPoint COM, setting Visible = $false is not always supported depending on the version.
    # We create a new presentation.
    $presentation = $ppt.Presentations.Add()

    # Slide 1: Title
    $slide1 = $presentation.Slides.Add(1, 1) # 1 = ppLayoutTitle
    $slide1.Shapes.Item(1).TextFrame.TextRange.Text = "Analisis Jaringan Universitas Jambi (UNJA) Mendalo"
    $slide1.Shapes.Item(2).TextFrame.TextRange.Text = "Hasil Observasi UPTIK"

    # Slide 2: Topologi & Media
    $slide2 = $presentation.Slides.Add(2, 2) # 2 = ppLayoutText
    $slide2.Shapes.Item(1).TextFrame.TextRange.Text = "Topologi Fisik & Logis"
    $text2 = $slide2.Shapes.Item(2).TextFrame.TextRange
    $text2.Text = "1. Topologi Fisik: Star (terpusat dari UPTIK ke setiap Fakultas)`n"
    $text2.Text += "2. Topologi Logis: VLAN (terpisah per fakultas)`n"
    $text2.Text += "3. Media Transmisi: Kabel Fiber Optic (FO)"

    # Slide 3: Manajemen IP & DHCP
    $slide3 = $presentation.Slides.Add(3, 2)
    $slide3.Shapes.Item(1).TextFrame.TextRange.Text = "Manajemen IP Address"
    $text3 = $slide3.Shapes.Item(2).TextFrame.TextRange
    $text3.Text = "- IP Publik: Tersedia 1 Blok (sekitar 200 IP /24)`n"
    $text3.Text += "- IP Privat: Kelas 10.10.x.x dengan subnet /21, /22, atau /24`n"
    $text3.Text += "- DHCP Server: Terpusat di Mendalo, dicampur merata tanpa pembedaan dosen/mahasiswa."

    # Slide 4: Router, Routing & Load Balancing
    $slide4 = $presentation.Slides.Add(4, 2)
    $slide4.Shapes.Item(1).TextFrame.TextRange.Text = "Perangkat & Protokol"
    $text4 = $slide4.Shapes.Item(2).TextFrame.TextRange
    $text4.Text = "- Protokol Routing: BGP (Border Gateway Protocol)`n"
    $text4.Text += "- ISP & Load Balancing: Icon+ dan Indosat (Aktif saling mem-backup)`n"
    $text4.Text += "- Perangkat Utama: Mikrotik (SFP 10 Gbps) & Ruijie Manageable Switch"

    # Slide 5: Tipe-Tipe Topologi
    $slide5 = $presentation.Slides.Add(5, 2)
    $slide5.Shapes.Item(1).TextFrame.TextRange.Text = "Teori: 5 Tipe Topologi Jaringan"
    $text5 = $slide5.Shapes.Item(2).TextFrame.TextRange
    $text5.Text = "1. Point to Point`n2. Bus`n3. Ring`n4. Star (Digunakan di UNJA)`n5. Tree"

    # Slide 6: Bukti Simulasi
    $slide6 = $presentation.Slides.Add(6, 1) # Title layout for placeholders
    $slide6.Shapes.Item(1).TextFrame.TextRange.Text = "Simulasi Cisco Packet Tracer"
    $slide6.Shapes.Item(2).TextFrame.TextRange.Text = "[ SILAKAN MASUKKAN SCREENSHOT PACKET TRACER & FOTO OBSERVASI DI SINI ]"

    $presentation.SaveAs($pptxPath)
    $presentation.Close()
    $ppt.Quit()
    Write-Host "PPTX created successfully at $pptxPath"
} catch {
    Write-Host "Error creating PPTX: $_"
}
