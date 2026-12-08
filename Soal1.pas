program Soal1;
uses crt;

var
    N, i, j: integer;
begin
    clrscr;
    repeat
        write('Masukkan N (bil.ganjil yang lebih atau sama dengan 3: ');
        readln(N);
        if (N < 3) or (N mod 2 <> 1) then
        writeln('Input tidak valid, ulangi!');
    until (N >= 3) and (N mod 2 = 1);

    for i := 1 to N do
    begin
        for j := 1 to N do
        begin
        if i = j then
            write('X')
        else
            write('#');
        if j < N then write(' ');
        end;
        writeln;
    end;
    readln;
end.