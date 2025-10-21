program Kasir;
uses crt;

var
    minyak,beras,gula,kecap,telur,jumlah,potongan : integer;
    total,pajak, total_bersih : real;
    member,yn : char;
    pilihan,mtd_bayar,membership : string;

label beli,tanya_member,belilagi,beli_ulang,metode_pembayaran;

const
    hrg_minyak = 20000;
    hrg_beras = 25000;
    hrg_kecap = 15000;
    hrg_gula = 18000;
    hrg_telur = 3000;

begin
    clrscr;
    beli:
    writeln('Daftar Barang');
    writeln('---------------------------------------------');
    writeln('[1] Minyak , Rp20.000/bks');
    writeln('[2] Beras , Rp25.000/bks');
    writeln('[3] Gula , Rp18.000/kg');
    writeln('[4] Kecap , Rp15.000/pcs');
    writeln('[5] Telur , Rp3.000/butir');
    writeln('---------------------------------------------');

    beli_ulang:
    write('Ingin beli apa? : ');
    readln(pilihan);
    if pilihan = '1' then
        begin
            write('beli berapa? : ');
            readln(jumlah);
            minyak := jumlah;
        end
    else if pilihan = '2' then
        begin
            write('beli berapa? : ');
            readln(jumlah);
            beras := jumlah;
        end
    else if pilihan = '3' then
        begin
            write('beli berapa? : ');
            readln(jumlah);
            gula := jumlah;
        end
    else if pilihan = '4' then
        begin
            write('beli berapa? : ');
            readln(jumlah);
            kecap := jumlah;
        end
    else if pilihan = '5' then
        begin
            write('beli berapa? : ');
            readln(jumlah);
            telur := jumlah;
        end
    else
    begin
        writeln('barang tidak ada dalam daftar');
        goto beli_ulang;
    end;

    belilagi:
    write('beli lagi? [y/n] : ');
    readln(yn);

    if yn = 'y' then 
    begin
        clrscr;
        goto beli;
    end
    else if yn = 'n' then 
    begin
        clrscr;
        writeln('Baiklah, belanja anda akan ditotal :)');
    end
    else
    begin
        writeln('ketik y untuk YA atau n untuk TIDAK');
        goto belilagi;
    end;

    total := (minyak * hrg_minyak) + (beras * hrg_beras) + (gula * hrg_gula) + (kecap * hrg_kecap) + (telur * hrg_telur);

    if total > 200000 then
    begin
        potongan := 15000;
    end
    else
        potongan := 0;

    tanya_member:
    write('Apakah anda member? [y/n]: ');
    readln(member);


    if member='y' then
    begin
        pajak := 0;
        membership := 'Member'
    end
    else if member='n' then
    begin
        pajak := total * 0.1;
        membership := 'Bukan Member'
    end
    else
    begin
        writeln('ketik y untuk YA atau n untuk TIDAK');
        goto tanya_member;
    end;
        
    clrscr;
    writeln('Metode pembayaran');
    writeln('-----------------------------');
    writeln('[1] QRIS');
    writeln('[2] Debit');
    writeln('[3] Tunai');
    writeln('-----------------------------');
    metode_pembayaran:
    write('Metode pembayaran yang digunakan : ');
    readln(mtd_bayar);

    case mtd_bayar of
        '1': potongan := potongan + 10000;
        '2': potongan := potongan + 15000;
        '3': potongan := potongan + 5000;
        else
        begin
            writeln('Ketik 1, 2 atau 3 untuk memilih');
            goto metode_pembayaran;
        end;
    end;

    case mtd_bayar of
        '1': mtd_bayar := 'QRIS';
        '2': mtd_bayar := 'Debit';
        '3': mtd_bayar := 'Tunai';
    end;

    clrscr;
    writeln('Hasil Belanja');
    writeln('--------------------------------------------------------');
    writeln('Total harga sebelum potongan dan pajak : Rp',total:0:0);
    writeln('Total harga sesudah potongan dan pajak : Rp',total + pajak - potongan:0:0);
    writeln('Membership : ',membership);
    writeln('Metode Pembayaran : ',mtd_bayar);


        
end.