program Soal2;
uses crt;
var
    suhu: array[1..50] of real;
    N, i, demam: integer;
    total, rata, tertinggi: real;
begin
    clrscr;
    repeat
        write('Jumlah pasien (Maksimal 50): ');
        readln(N);
    until (N >= 1) and (N <= 50);

    total := 0;
    for i := 1 to N do
    begin
        write('Suhu pasien ke-', i, ': ');
        readln(suhu[i]);
        total := total + suhu[i];
    end;

    tertinggi := suhu[1];
    demam := 0;
    for i := 1 to N do
    begin
        if suhu[i] > tertinggi then tertinggi := suhu[i];
        if suhu[i] >= 37.5 then demam := demam + 1;
    end;
    rata := total / N;

    writeln;
    writeln('Rata-rata suhu   : ', rata:0:2);
    writeln('Suhu tertinggi   : ', tertinggi:0:2);
    writeln('Pasien demam     : ', demam, ' orang');
    readln;
end.