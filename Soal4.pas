program Soal4;
uses crt;
type
    TPasien = record
        IDPasien, Nama: string;
        BiayaKonsultasi, BiayaObat, TotalBayar: longint;
    end;
var
    data: array[1..30] of TPasien;
    N, i: integer;
    grand: longint;
begin
    clrscr;
    repeat
        write('Jumlah pasien (Maksimal 30): ');
        readln(N);
    until (N >= 1) and (N <= 30);

    grand := 0;
    for i := 1 to N do
    begin
        writeln('Data pasien ke-', i);
        write('  ID Pasien        : '); readln(data[i].IDPasien);
        write('  Nama             : '); readln(data[i].Nama);
        write('  Biaya konsultasi : '); readln(data[i].BiayaKonsultasi);
        write('  Biaya obat       : '); readln(data[i].BiayaObat);
        data[i].TotalBayar := data[i].BiayaKonsultasi + data[i].BiayaObat;
        grand := grand + data[i].TotalBayar;
    end;

    writeln;
    writeln('REKAPITULASI TAGIHAN :');
    for i := 1 to N do
    begin
        writeln(i, '. ID Pasien   : ', data[i].IDPasien);
        writeln('   Nama Pasien : ', data[i].Nama);
        writeln('   Konsultasi  : Rp.', data[i].BiayaKonsultasi);
        writeln('   Obat        : Rp.', data[i].BiayaObat);
        writeln('   Total       : Rp.', data[i].TotalBayar);
    end;
    writeln('Total seluruh tagihan: Rp.', grand);
    readln;
end.