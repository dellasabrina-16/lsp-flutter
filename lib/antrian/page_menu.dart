import 'package:flutter/material.dart';
import 'package:flutter_application_1/antrian/model_layanan.dart';
import 'package:flutter_application_1/antrian/page_konfirmasi.dart';

class MenuLayanan extends StatelessWidget {
  const MenuLayanan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Aplikasi Antrian Puskesmas'))),
      body: Padding(
        padding: EdgeInsets.all(
          16,
        ), //menggunakan grid dibungkus padding sebesar 16
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, //kesamping mengambil 2 data
            crossAxisSpacing:
                10, //setiap jarak horizonal dan vertikal berjarak 10 (jarak antar kotak)
            mainAxisSpacing: 10, //
            childAspectRatio: 1, //
          ),
          itemCount: dataLayanan.length, //mengambil panjang data layanan
          itemBuilder: (context, index) {
            final layanan = dataLayanan[index];
            return Card(
              color: Colors.white,
              child: InkWell( //fungsi hover ketika di klik
                //fungsi agar bisa di klik
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => KonfirmasiAntrian(layanan: layanan),));
                },
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        backgroundColor: layanan.warna.withOpacity(
                          0.1,
                        ), //setelah angka kurung siku untuk warna kasih tanda seru
                        radius: 30,
                        child: Icon(layanan.ikon, size: 40, color: layanan.warna),
                      ), //supaya bentuk icon lingkaran
                      SizedBox(height: 10),
                      Text(layanan.nama, style: TextStyle(fontWeight: FontWeight.bold),),
                      Text(layanan.keterangan),
                    ],
                  ),
                ),
              ),
            );
          }, //butuh lenght data milik layanan tadi menggunakan itemCount
        ),
      ),
    );
  }
}