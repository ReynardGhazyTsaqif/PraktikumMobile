import 'dart:io';

void main() {
  print("Laundry Rynn");
  print("Pilih layanan yang anda inginkan:");
  print("1. Cuci + Setrika (Rp6.000/kg)");
  print("2. Cuci saja (Rp4.000/kg)");
  print("3. Setrika saja (Rp3.000/kg)");
  stdout.write("Masukkan pilihan layanan (1-3): ");
  int kodeLayanan = int.parse(stdin.readLineSync()!);

  stdout.write("Masukkan berat cucian kain anda(kg): ");
  int beratKilo = int.parse(stdin.readLineSync()!);

  int tarifPerKG = 0;
  if (kodeLayanan == 1) {
    tarifPerKG = 6000;
  } else if (kodeLayanan == 2) {
    tarifPerKG = 4000;
  } else if (kodeLayanan == 3) {
    tarifPerKG = 3000;
  } else {
    print("Layanan tidak ditemukan, Pilih 1-3!");
    return;
  }

  int jumlahTagihan = tarifPerKG * beratKilo;

  double potonganPersen = 0;
  if (jumlahTagihan >= 100000) {
    potonganPersen = 0.10;
  } else if (jumlahTagihan >= 50000) {
    potonganPersen = 0.05;
  }

  double bayarAkhir = jumlahTagihan - (jumlahTagihan * potonganPersen);

  print("\nStruk Laundry Rynn");
  print("Layanan dipilih: $kodeLayanan");
  print("Bobot: $beratKilo kg");
  print("Tarif/kg: Rp$tarifPerKG");
  print("Tagihan: Rp$jumlahTagihan");
  print("Potongan: ${potonganPersen * 100}%");
  print("Total bayar: Rp$bayarAkhir");
}
