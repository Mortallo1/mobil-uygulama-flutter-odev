import 'package:flutter/material.dart';

void main() {
  runApp(const BasvuruUygulamasi());
}

class BasvuruUygulamasi extends StatelessWidget {
  const BasvuruUygulamasi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('İş Başvuru Formu')),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: BasvuruFormu(),
        ),
      ),
    );
  }
}

class BasvuruFormu extends StatelessWidget {
  const BasvuruFormu({super.key});

  
  Widget _kisaTextField(String baslik, {TextInputType tip = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        keyboardType: tip,
        decoration: InputDecoration(
          labelText: baslik,
          border: const OutlineInputBorder(), 
        ),
      ),
    );
  }

 
  Widget _kisaDropdown(String baslik, List<String> secenekler) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: baslik,
          border: const OutlineInputBorder(),
        ),
        items: secenekler.map((String secenek) {
          return DropdownMenuItem(value: secenek, child: Text(secenek));
        }).toList(),
        onChanged: (deger) {}, 
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    
    return SingleChildScrollView( 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _kisaTextField('Ad Soyad'),
          _kisaTextField('E-posta Adresi', tip: TextInputType.emailAddress),
          _kisaTextField('Telefon Numarası', tip: TextInputType.phone),
          _kisaTextField('Doğum Tarihi (GG.AA.YYYY)'), 
          
          _kisaDropdown('Eğitim Durumu', ['Lise', 'Ön Lisans', 'Lisans', 'Yüksek Lisans']),
          
          _kisaTextField('En Son Mezun Olunan Okul ve Bölüm'),
          _kisaTextField('Yabancı Dil Bilgisi'),
          _kisaTextField('Kullandığınız Programlar'),
          _kisaTextField('Bildiğiniz Diller (Yazılım vb.)'),
          
          _kisaDropdown('Başvuru İçin Çalışma Şekli', ['Tam Zamanlı', 'Yarı Zamanlı', 'Uzaktan', 'Hibrit']),

          const SizedBox(height: 10),
          
         
          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () {}, 
                icon: const Icon(Icons.attach_file), 
                label: const Text('Dosya Ekle (Projeler)'),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text('Henüz dosya seçilmedi...', style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Gönder Butonu
          ElevatedButton(
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
            onPressed: () {},
            child: const Text('Başvuruyu Gönder', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}