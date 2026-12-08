program Soal3;
uses crt;
var
    nama: string;
    konsultasi, obat, total: longint;
    isBPJS: char;

function HitungTotalBiaya(konsultasi, obat: longint): longint;
begin
    HitungTotalBiaya := konsultasi + obat;
end;

procedure CetakTagihan(nama: string; total: longint; isBPJS: char);
begin
    writeln('TAGIHAN :');
    writeln('Nama pasien : ', nama);
    writeln('Total biaya : Rp', total);
    if (isBPJS = 'Y') or (isBPJS = 'y') then
        writeln('Yang dibayar: Rp0 (gratis, peserta BPJS)')
    else
        writeln('Yang dibayar: Rp', total);
end;

begin
    clrscr;
    write('Nama pasien       : '); readln(nama);
    write('Biaya konsultasi  : '); readln(konsultasi);
    write('Biaya obat        : '); readln(obat);
    write('Peserta BPJS (Y/T): '); readln(isBPJS);
    total := HitungTotalBiaya(konsultasi, obat);
    CetakTagihan(nama, total, isBPJS);
    readln;
end.