program Soal5;
uses crt;
var
    pilihan: integer;
    berat, tinggi, bmi, suhu, air: real;
begin
    clrscr;
    repeat
        writeln;
        writeln('MENU :');
        writeln('1. Hitung Indeks Massa Tubuh (BMI)');
        writeln('2. Cek Kategori Suhu Tubuh');
        writeln('3. Hitung Kebutuhan Air Minum Harian');
        writeln('4. Keluar');
        write('Pilihan: ');
        readln(pilihan);

    case pilihan of
     1: begin
            write('Berat (kg)   : '); readln(berat);
            write('Tinggi (m)   : '); readln(tinggi);
            bmi := berat / (tinggi * tinggi);
            writeln('BMI Anda: ', bmi:0:2);
        end;
     2: begin
            write('Suhu tubuh (C): '); readln(suhu);
            if suhu >= 37.5 then
                writeln('Kategori: Demam')
            else
                writeln('Kategori: Normal');
        end;
     3: begin
            write('Berat (kg): '); readln(berat);
            air := berat * 30;
            writeln('Kebutuhan air minum: ', air:0:0, ' ml per hari');
        end;
     4: writeln('Terima kasih, program selesai.');
        else
            writeln('Pilihan tidak valid!');
        end;
    until pilihan = 4;
end.