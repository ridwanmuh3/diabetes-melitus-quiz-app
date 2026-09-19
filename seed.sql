-- Seed 10 soal. Jalankan di Supabase SQL Editor.
insert into questions (text, answers, correct_answer_index, explanation, image_url, "order") values
('Apa itu diabetes melitus?', '["Kekurangan sel merah","Terlalu banyak kadar gula dalam darah","Banyaknya lemak dalam tubuh","Keadaan saat susah bernapas"]'::jsonb, 1, 'Diabetes meletus atau biasa disebut kencing manis adalah penyakit jangka panjang yang perlu diwaspadai. Diabetes melitus ini terjadi ketika tubuh pengidapnya tidak lagi mampu mengambil gula (glukosa) ke dalam sel dan menggunakannya sebagai energi dan Kondisi ini pada akhirnya menghasilkan penumpukan gula ekstra dalam aliran darah tubuh kita. Yang terbukti dengan seseorang yang terkena diabetes Melitus yaitu
      <ol type="1" class="mb-3 mt-3 ps-5 space-y-2 list-decimal list-outside">
        <li>Menunjukkan gejala DM + kadar gula darah sewaktu > 200gr/dl</li>
        <li>Menunjukkan gejala DM + kadar gula darah puasa > 126 gr/dl</li>
      </ol>
      Penyakit diabetes yang tidak terkontrol dengan baik dapat menyebabkan kerusakan pada berbagai organ dan jaringan tubuh.
      Contohnya organ seperti jantung, ginjal, mata, dan saraf.', '', 0),
('Apa perbedaan diabetes melitus tipe 1 dan diabetes melitus tipe 2 jika dilihat dari insulinnya?', '["Tipe 1 : Insulin tidak dibuat,\ntipe 2 : Insulin dibuat tapi tidak cukup","Tipe 1 : Insulin dibuat tapi tidak cukup,\ntipe 2 : Insulin tidak dibuat","Tipe 1 dan Tipe 2 : Insulin tidak dibuat","Tipe 1 dan Tipe 2 : Insulin dibuat tapi tidak cukup"]'::jsonb, 0, 'Insulin adalah hormon yang membantu mengendalikan kadar gula darah dalam tubuh.
    Gula darah dalam tubuh memiliki fungsi utama yaitu sebagai sumber energi agar kita bisa bergerak.<br>
    <ul class="mb-3 mt-3 ps-5 space-y-2 list-outside list-disc">
      <li>
        Pada Diabetes melitus tipe 1 :<br>
        Hormon insulin tidak diproduksi di pankreas karena sel-selnya telah rusak
      </li>
      <li>
        Pada Diabetes melitus tipe 2 :<br>
        Hormon insulin diproduksi tapi tidak cukup untuk memenuhi kebutuhan insulin yang diperlukan
      </li>
    </ul>', '', 1),
('Perhatikan pernyataan dibawah ini untuk menjawab pertanyaan
    <ol class="mb-3 mt-3 ps-5 space-y-2 list-decimal list-outside">
      <li>Memperbanyak porsi makan</li>
      <li>Rutin berolahraga</li>
      <li>Melakukan pengecekan gula darah secara rutin</li>
      <li>Banyak minum air teh</li>
      <li>Tidak merokok</li>
    </ol>
    Manakah dari pernyataan diatas yang merupakan pencegahan dari diabetes melitus?', '["1 dan 5","3 dan 4","2, 3 dan 4","2, 3 dan 5"]'::jsonb, 3, 'Cara mencegah Diabetes Melitus
    <ol class="mb-3 mt-3 ps-5 space-y-2 list-decimal list-outside">
      <li>Menjaga berat badan ideal</li>
      <li>Menerapkan pola makan sehat</li>
      <li>Menjaga porsi makan</li>
      <li>Rutin berolahraga</li>
      <li>Tidak merokok</li>
      <li>Banyak minum air putih</li>
      <li>Kelola stress</li>
      <li>Melakukan pengecekan gula darah secara rutin</li>
    </ol>', '', 2),
('Apa yang tidak termasuk dalam tanda dan gejala dm tipe 1 dan 2', '["Sering haus (polidipsia)","Berat badan turun","Suhu badan meningkat (hipertermi)","Kelelahan"]'::jsonb, 2, '
    Ada beberapa tanda dan gejala dm tipe 1 dan 2 yaitu diantaranya :<br>
    <b>Tanda dan gejala dm tipe 1</b><br>
    Beberapa gejala dari diabetes tipe 1, antara lain:<br>
    <ol class="mb-3 mt-3 ps-5 space-y-2 list-outside list-disc">
      <li>Sering buang air kecil, terutama pada malam hari (polyuria)</li>
      <li>Sering haus (polydipsia)</li>
      <li>Sering merasa lapar (polyphagia)</li>
      <li>Berat badan turun meskipun pola makan tetap sama</li>
      <li>Pandangan kabur</li>
      <li>Kelelahan terus-menerus</li>
      <li>Mudah diserang penyakit infeksi</li>
      <li>Luka yang lama sembuh</li>
      <li>Merasa kaku atau kesemutan pada kaki</li>
    </ol>
    Pada pengidap diabetes tipe 1, gejala bisa terjadi secara tiba-tiba. Sebaiknya jangan abaikan ketika kamu mengalami keluhan kesehatan yang terkait dengan gejala diabetes tipe 1.<br><br>
    <b>Tanda dan gejala dm tipe 2</b><br>
    <ol class="mb-3 mt-3 ps-5 space-y-2 list-outside list-decimal">
      <li>Peningkatan frekuensi buang air kecil, terutama di malam hari</li>
      <li>Merasa haus sepanjang waktu</li>
      <li>Merasa sangat lelah</li>
      <li>Penurunan berat badan seccara tiba-tiba</li>
      <li>Gatal di sekitar kelamin</li>
      <li>Sariawan berulang kali</li>
      <li>Luka yang sulit sembuh</li>
      <li>Penglihatan kabur</li>
      <li>Mudah terserang infeksi</li>
      <li>Nyeri atau mati rasa pada kaki dan tangan</li>
      <li>Kesemutan</li>
    </ol>', '', 3),
('Apa faktor Risiko diabetes melitus (DM) yang bisa diubah?', '["Faktor usia","Obesitas","Jenis kelamin","Faktor keturunan (genetika)"]'::jsonb, 1, 'Faktor yang dapat diubah :<br>
      <ol class="mb-3 mt-3 ps-5 space-y-2 list-outside list-decimal">
        <li>Obesitas, penumpukan lemak dalam tubuh yaitu kalori yang masuk ke tubuh lebih tinggi dibandingkan aktivitas fisik yang dilakukan untuk membakarnya sehingga lemak menumpuk dan meningkatkan risiko DM tipe 2</li>
        <li>Kebiasaan merokok, sensitivitas insulin dapat turun oleh nikotin dan bahan kimia berbahaya lain di dalam rokok. Nikotin dapat meningkatkan kadar hormon katekolamin seperti adrenalin dan noradrenalin. Pelepasan adrenalin mengakibatkan naiknya kadar glukkosa darah</li>
        <li>Kurangnya aktivitas fisik</li>
        <li>Hipertensi</li>
      </ol>
      Adapun faktor resiko yang tidak dapat diubah diantaranya : <br>
      <ol class="mb-3 mt-3 ps-5 space-y-2 list-outside list-decimal">
        <li>Faktor usia</li>
        <li>Faktor keturunan (genetika)</li>
        <li>Jenis kelamin</li>
      </ol>', '', 4),
('Mengapa penting bagi penderita DM untuk memperhatikan asupan serat dalam diet mereka?', '["Serat membantu mengendalikan gula darah","Serat tidak memiliki peran dalam kesehatan pencernaan","Serat meningkatkan risiko komplikasi DM","Serat hanya menyebabkan kembung dan tidak nyaman"]'::jsonb, 0, 'Serat membantu mengendalikan gula darah dengan memperlambat penyerapan glukosa, sehingga mencegah lonjakan gula darah yang tajam setelah makan', '', 5),
('Apa yang menyebabkan gangguan pada metabolisme karbohidrat, lemak, dan protein pada diabetes melitus?', '["Kekurangan asupan makanan","Ketidakseimbangan hormon tiroid","Gangguan dalam produksi insulin atau kerja insulin","Penurunan aktivitas fisik"]'::jsonb, 2, 'Gangguan pada metabolisme karbohidrat, lemak, dan protein pada diabetes melitus disebabkan oleh anomali dalam sekresi insulin atau kerja insulin, atau keduanya. Insulin adalah hormon yang mengatur metabolisme glukosa dan lemak dalam tubuh. Kekurangan asupan makanan, ketidakseimbangan hormon tiroid, dan penurunan aktivitas fisik dapat mempengaruhi metabolisme tubuh, tetapi tidak secara langsung terkait dengan gangguan metabolisme karbohidrat, lemak, dan protein yang khas dari diabetes melitus.', '', 6),
('Diabetes melitus merupakan suatu kelainan yang ditandai dengan hiperglikemia (kadar gula darah tinggi). Manakah dari berikut ini yang bukan merupakan ciri umum diabetes melitus tipe 2 ?', '["Gangguan sekresi insulin (penurunan kemampuan sel-sel beta pankreas dalam memproduksi insulin)","Peningkatan resistensi insulin (sel-sel tubuh tidak dapat menggunakan gula darah dengan baik)","Ketoasidosis diabetikum (asam darah (keton) berlebihan)","Produksi glukosa hati yang berlebihan"]'::jsonb, 2, 'Kadar gula darah tinggi: Diabetes tipe 2 ditandai dengan tingginya kadar glukosa dalam darah karena ketidakmampuan tubuh menggunakan insulin secara efektif. <br>
    Resistensi insulin: Insulin adalah hormon yang membantu mengatur kadar gula darah. Pada diabetes tipe 2, tubuh menjadi resisten terhadap insulin, yang berarti sel-sel tubuh tidak merespons insulin seefektif seharusnya.<br>
    Glukoneogenesis adalah proses di mana hati memproduksi glukosa dari sumber non-karbohidrat seperti asam amino dan lemak. Pada penderita diabetes tipe 2, glukoneogenesis dapat menyebabkan peningkatan kadar gula darah, yang merupakan ciri khas penyakit ini. <br>
    Resistensi insulin berarti sel-sel tubuh tidak merespons insulin seefektif yang seharusnya, sehingga tidak mudah menyerap glukosa dari aliran darah. Hal ini menyebabkan peningkatan kadar glukosa darah, yang dapat merangsang glukoneogenesis di hati.<br>
    Ketoasidosis diabetik (DKA) adalah komplikasi diabetes serius yang terjadi ketika tubuh memproduksi keton (sejenis asam) dalam jumlah tinggi karena kekurangan insulin dalam tubuh. Hal ini paling sering terlihat pada penderita diabetes tipe 1, namun bisa juga terjadi pada penderita diabetes tipe 2.', '', 7),
('Perhatikan pernyataan dibawah ini untuk menjawab pertanyaan
    <ol type="1" class="mb-3 mt-3 ps-5 space-y-2 list-decimal list-outside">
      <li>Ajarkan Anak tentang DM Tipe 1</li>
      <li>Gunakan insulin setiap hari seumur hidup</li>
      <li>Atur pola makan sehat sesuai kebutuhan</li>
      <li>Rutin berolahraga</li>
      <li>Segera cek gula darah sewaktu secara rutin</li>
    </ol>
    Bagaimanakah cara mengendalikan Diabetes Melitus Tipe 1 pada Anak?', '["1, 3, 4","1 dan 3","5 dan 1","Semua benar"]'::jsonb, 3, 'Diabetes melitus (DM) tidak bisa disembuhkan. Pengobatan yang dilakukan hanya bertujuan untuk menjaga keseimbangan kadar glukosa darah dan mengendalikan gejala. Selain itu, pengobatan juga dilakukan untuk mencegah komplikasi yang dapat terjadi di kemudian hari.<br>
    <ol type="1" class="mb-3 mt-3 ps-5 space-y-2 list-decimal list-outside">
      <li>Insulin untuk mengontrol glukosa darah. Pemberian insulin ini dengan cara disuntikkan pada lapisan di bawah kulit sekitar 3-4 kali sehari sesuai dosis yang dianjurkan dokter</li>
      <li>Pola makan sehat dan olahraga teratur untuk membantu mengontrol tingkat glukosa darah</li>
    </ol>', '', 8),
('Hal apa yang tidak termasuk penyebab seseorang mengalami kencing manis atau diabetes mellitus?', '["Kurang insulin dalam tubuh","Kadar gula darah yang tinggi","Faktor genetik","Kadar gula darah rendah"]'::jsonb, 3, 'Diabetes tipe 1 adalah kondisi kadar gula darah tinggi yang disebabkan oleh kurangnya hormon insulin dalam tubuh. Sedangkan, diabetes tipe 2 merupakan penyakit kadar gula darah tinggi karena pada awalnya sel tubuh tidak dapat menggunakan hormon insulin secara optimal (pada kondisi yang lebih advanced keduanya menjadi serupa dalam mekanismenya).<br>
    Ada beberapa faktor yang berkontribusi terhadap perkembangan diabetes melitus tipe 2, termasuk:<br>
    <ul type="1" class="mb-3 mt-3 ps-5 space-y-2 list-disc list-outside">
      <li>Faktor genetik dan riwayat keluarga</li>
      <li>Obesitas</li>
      <li>Gaya hidup tidak sehat</li>
      <li>Usia dan faktor hormonal</li>
    </ul>', '', 9);