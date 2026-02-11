import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/antrian/model_layanan.dart';
import 'package:intl/intl.dart';

class TiketAntrian extends StatefulWidget {
  final Layanan layanan;
  final String nomorAntrian;
  const TiketAntrian({
    Key? key,
    required this.layanan,
    required this.nomorAntrian,
  }) : super(key: key);

  @override
  State<TiketAntrian> createState() => _TiketAntrianState();
}

class _TiketAntrianState extends State<TiketAntrian> {
  // Inisialisasi Library Printer
  BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;

  List<BluetoothDevice> _devices = [];
  BluetoothDevice? _selectedDevice;
  bool _isConnected = false;
  bool _isPrinting = false;

  @override
  void initState() {
    super.initState();
    _initBluetooth();
  }

  // Mencari perangkat yang sudah dipasangkan (Bonded Devices)
  Future<void> _initBluetooth() async {
    List<BluetoothDevice> devices = await bluetooth.getBondedDevices();
    setState(() {
      _devices = devices;
    });
  }

  // Menampilkan Dialog Pilih Printer
  Future<void> _selectPrinter() async {
    if (_devices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Tidak ada perangkat Bluetooth yang ditemukan.',
          ),
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return ListView.builder(
          itemCount: _devices.length,
          itemBuilder: (BuildContext context, int index) {
            return ListTile(
              title: Text(_devices[index].name ?? "Perangkat tidak dikenali"),
              subtitle: Text(
                _devices[index].address ?? "Alamat tidak ditemukan",
              ),
              onTap: () {
                setState(() {
                  _selectedDevice = _devices[index];
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Printer Dipilih: ${_selectedDevice!.name}'),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  // LOGIKA CETAK MENGGUNAKAN BLUE_THERMAL_PRINTER
  Future<void> _printTicket() async {
    if (_selectedDevice == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mohon pilih printer bluetooth terlebih dahulu.'),
        ),
      );
      return;
    }

    setState(() {
      _isPrinting = true;
    });

    try {
      // 1. Koneksi ke Printer
      await bluetooth.connect(_selectedDevice!);

      // 2. Perintah Cetak
      // printCustom(text, size, align)
      // size: 0 (kecil), 1 (sedang), 2 (besar), 3 (sangat besar)
      // align: 0 (kiri), 1 (tengah), 2 (kanan)

      bluetooth.printCustom("PUSKEMAS(alah)", 1, 1);
      bluetooth.printCustom("LIVER lIVER ON THE STREET", 0, 1);

      bluetooth.printNewLine();
      bluetooth.printNewLine();

      // bluetooth.printCustom("ANTRIAN ${widget.layanan.nama}", 1, 1);
      bluetooth.printCustom("ANTRIAN ${widget.layanan.nama}", 1, 1);

      bluetooth.printNewLine();
      // Cetak nomor antrian ukuran besar di tengah
      bluetooth.printCustom(widget.nomorAntrian, 3, 1);

      bluetooth.printNewLine();
      bluetooth.printCustom("----------------------------", 0, 1);

      // Cetak Tanggal
      final now = DateTime.now();
      final formatter = DateFormat('dd-MM-yyyy HH:mm');
      bluetooth.printCustom(formatter.format(now), 0, 1);
      bluetooth.printCustom("LSP 2026 - Della", 0, 1);

      bluetooth.printNewLine();
      bluetooth.printCustom("Mohon menunggu panggilan...", 0, 1);

      bluetooth.printNewLine();
      bluetooth.printNewLine();
      bluetooth.printNewLine();

      // 3. Putus Koneksi
      await bluetooth.disconnect();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Berhasil Mencetak!'),
          backgroundColor: Colors.green,
        ),
      );

      //memberi jeda sedikit sebelum kembali ke menu utama
      await Future.delayed(Duration(milliseconds: 800));

      //kembali ke halaman menu otomatis
      Navigator.popUntil(context, (route) => route.isFirst);
    } catch (e) {
      print("Error Printing: $e");
      //jika error cetak, TIDAK kembali ke menu, harus coba cetak ulang
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mencetak: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      //memastikan tombol cetak aktif kembali
      if (mounted) {
        setState(() {
          _isPrinting = false;
        });
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Tiket Antrian')),
      automaticallyImplyLeading: false,),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Silakan Ambil Tiket Anda', style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
                border: Border.all(color: Colors.grey),
              ),
              child: Column(
                children: [
                  Text(
                    'PUSKESMAS LAA',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  Divider(),
                  SizedBox(height: 5),
                  //karena diantar pemanggilan menggunakan widget
                  Text(widget.layanan.nama),
                  SizedBox(height: 5),
                  Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      widget.nomorAntrian,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    DateFormat('dd/MM/yyyy hh:mm').format(DateTime.now())
                  ),
                  Divider(),
                  SizedBox(height: 5),
                  Text('Terima Kasih'),
                ],
              ),
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: 
                  ElevatedButton.icon(
                    onPressed: _selectPrinter,
                    icon: Icon(Icons.bluetooth),
                    label: Text(_selectedDevice?.name ?? 'Pilih Printer'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.greenAccent,
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: 
                  ElevatedButton.icon(
                    onPressed: _isPrinting? null:_printTicket,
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
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              child: Text('KEMBALI KE MENU'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
