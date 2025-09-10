import 'dart:io';

class JenisLayanan {
  String namaLayanan;
  int hargaSatuan;

  JenisLayanan(this.namaLayanan, this.hargaSatuan);
}

class ProsesLaundry {
  JenisLayanan pilihanLayanan;
  int jumlahBerat;

  ProsesLaundry(this.pilihanLayanan, this.jumlahBerat);

  int hitungSubtotal() {
    return pilihanLayanan.hargaSatuan * jumlahBerat;
  }

  double tentukanDiskon() {
    int subtotal = hitungSubtotal();
    if (subtotal >= 100000) {
      return 0.10;
    } else if (subtotal >= 50000) {
      return 0.05;
    }
    return 0;
  }

  double totalPembayaran() {
    int subtotal = hitungSubtotal();
    double diskon = tentukanDiskon();
    return subtotal - (subtotal * diskon);
  }
}

void main() {
  var layananA = JenisLayanan("Cuci + Setrika", 6000);
  var layananB = JenisLayanan("Cuci", 4000);
  var layananC = JenisLayanan("Setrika", 3000);

  print("=== Mini Laundry OOP ===");
  print("1. ${layananA.namaLayanan} (Rp${layananA.hargaSatuan}/kg)");
  print("2. ${layananB.namaLayanan} (Rp${layananB.hargaSatuan}/kg)");
  print("3. ${layananC.namaLayanan} (Rp${layananC.hargaSatuan}/kg)");

  stdout.write("Pilih layanan (1-3): ");
  int opsi = int.parse(stdin.readLineSync()!);

  stdout.write("Masukkan berat cucian (kg): ");
  int bobotInput = int.parse(stdin.readLineSync()!);

  JenisLayanan? layananTerpilih;
  if (opsi == 1) {
    layananTerpilih = layananA;
  } else if (opsi == 2) {
    layananTerpilih = layananB;
  } else if (opsi == 3) {
    layananTerpilih = layananC;
  } else {
    print("Pilihan tidak valid!");
    return;
  }

  var transaksi = ProsesLaundry(layananTerpilih, bobotInput);

  print("\n=== Struk Laundry OOP ===");
  print("Layanan: ${layananTerpilih.namaLayanan}");
  print("Berat: $bobotInput kg");
  print("Harga/kg: Rp${layananTerpilih.hargaSatuan}");
  print("Subtotal: Rp${transaksi.hitungSubtotal()}");
  print("Diskon: ${transaksi.tentukanDiskon() * 100}%");
  print("Total bayar: Rp${transaksi.totalPembayaran()}");
}
