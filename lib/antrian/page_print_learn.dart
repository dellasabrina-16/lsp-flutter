import 'package:flutter/material.dart';

class TiketAntrian1 extends StatefulWidget {
  const TiketAntrian1({super.key});

  @override
  State<TiketAntrian1> createState() => _TiketAntrian1State();
}

class _TiketAntrian1State extends State<TiketAntrian1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tiket Antrian')),
      body: Center(
        child: (Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Text('Silakan Ambil Tiket Anda', style: TextStyle(fontSize: 20,)),
              SizedBox(height: 10,),
              Card(
                child: Center(
                  child: Column(
                    children: [
                      SizedBox(height: 10),
                      Text(
                        'PUSKESMAS LAA',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Divider(),
                      SizedBox(height: 5),
                      Text('Poli Gizi'),
                      SizedBox(height: 5),
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration: BoxDecoration(color: Colors.grey[300]),
                        child: Column(
                          children: [
                            Text(
                              'C-001',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Text('28-01-2025 09:57'),
                      Divider(),
                      SizedBox(height: 5),
                      Text('Terima Kasih'),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.bluetooth),
                      label: Text('Pilih Printer'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.greenAccent,
                      ),
                    ),
                  ),
                  SizedBox(width: 10,),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.print),
                      label: Text('Cetak'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.lightBlueAccent,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {},
                child: Text('KEMBALI KE MENU'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}
