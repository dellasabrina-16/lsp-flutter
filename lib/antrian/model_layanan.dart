import 'package:flutter/material.dart';

class Layanan {
  final String nama;
  final String keterangan;
  final IconData ikon;
  final String kode;
  final Color warna;

  Layanan({
    required this.nama,
    required this.keterangan,
    required this.ikon,
    required this.kode,
    required this.warna,
  });
}

final List<Layanan> dataLayanan = [
  Layanan(
    nama: 'Poli Umum',
    keterangan: 'Layanan Umum',
    ikon: Icons.diversity_1,
    kode: 'A',
    warna: Colors.green!,
  ),
  Layanan(
    nama: 'Poli Gigi',
    keterangan: 'Layanan Gigi',
    ikon: Icons.health_and_safety,
    kode: 'B',
    warna: Colors.blue!,
  ),
  Layanan(
    nama: 'Poli Gizi',
    keterangan: 'Layanan Gizi',
    ikon: Icons.coffee,
    kode: 'C',
    warna: Colors.amber!,
  ),
  Layanan(
    nama: 'Laboratorium',
    keterangan: 'Layanan Lab',
    ikon: Icons.coronavirus,
    kode: 'D',
    warna: Colors.brown!,
  ),
]; //LIST
