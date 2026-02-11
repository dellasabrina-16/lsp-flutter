import 'package:flutter/material.dart';
import 'package:flutter_application_1/antrian/main.dart';
import 'package:flutter_application_1/antrian/model_layanan.dart';
import 'package:flutter_application_1/antrian/page_tiket.dart';

class KonfirmasiAntrian extends StatelessWidget {
  final Layanan layanan;
  //fungsi auto increment
  String _generateNomorAntrian(){
    //menghubungkan ke kode
    int nomorSaatIni = nomorAntrian[layanan.kode] ?? 0;
    int nomorBaru = nomorSaatIni + 1;

    return '${layanan.kode} - ${nomorBaru.toString().padLeft(3, '0')}';
  }
  const KonfirmasiAntrian({ //generate
    Key? key,
    required this.layanan,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //manggil auto increment
    String nomorTiket = _generateNomorAntrian();
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Konfirmasi Antrian')),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.confirmation_num, color: Colors.amber[700], size: 70),
            SizedBox(height: 20),
            Text('Apakah anda yakin ingin mengantri di:'),
            SizedBox(height: 10),
            Text(
              layanan.nama,
              style: TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  Text('Nomor Antrian Anda:'),
                  SizedBox(height: 10),
                  Text(
                    nomorTiket,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'BATAL',
                     style: TextStyle(color: Colors.white)
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    //Update Data
                    nomorAntrian[layanan.kode] = (nomorAntrian[layanan.kode] ?? 0) + 1;

                    //Pindah Halaman
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TiketAntrian(layanan: layanan, nomorAntrian: nomorTiket),));
                  },
                  child: Text(
                    'SUDAH SESUAI',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightGreen,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
