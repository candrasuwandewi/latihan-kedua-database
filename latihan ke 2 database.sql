-- join, Inner Join,
SELECT INV.idinvoice, INV.kasir, INV.penerima, IND.idbarang, IND.qty, IND.diskon, SB.namabarang, SB.hargabarang, SB.hargabarang*IND.qty - IND.diskon AS stotal
FROM invoicedatail AS IND INNER JOIN invoices AS INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang AS SB ON IND.idbarang = SB.idbarang
ORDER BY INV.idinvoice;

-- 
SELECT SB.idbarang,  IND.iddetail
FROM invoicedatail IND LEFT JOIN stokbarang SB ON IND.idbarang = SB.idbarang;

-- LATIHAN
-- 1
SELECT INV.idinvoice, INV.tgl, INV.kasir, INV.penerima, IND.idbarang, SB.namabarang, SB.hargabarang, IND.qty, IND.diskon, SB.hargabarang * IND.qty - IND.diskon stotal
FROM invoicedatail IND INNER JOIN invoices INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
WHERE INV.tgl BETWEEN '2026-10-01' AND '2026-10-31' ORDER BY INV.idinvoice ASC;

-- 2
SELECT SB.idbarang, SB.namabarang, SB.hargabarang, SB.stok, SB.jenis
FROM stokbarang SB LEFT JOIN invoicedatail IND ON SB.idbarang = IND.idbarang WHERE IND.idbarang IS NULL
ORDER BY SB.idbarang ASC;

-- 3
SELECT INV.idinvoice, INV.tgl, INV.jam, INV. alamat, INV.kasir, INV.penerima, IND.idbarang, SB.namabarang, SB.hargabarang, IND.qty, IND.diskon, 
SB.hargabarang * IND.qty - IND.diskon stotal, INV.diskon diskon_invoice, IND.diskon diskon_item, INV.tbayar
FROM invoicedatail IND INNER JOIN invoices INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
WHERE INV.penerima LIKE '%Sari Dewi%' ORDER BY INV.idinvoice ASC, IND.iddetail ASC;

-- 4
SELECT INV.idinvoice, INV.tgl, INV.jam, INV. alamat, INV.kasir, INV.penerima, IND.idbarang, SB.namabarang, SB.hargabarang, IND.qty, IND.diskon, 
SB.hargabarang * IND.qty - IND.diskon stotal
FROM invoicedatail IND INNER JOIN invoices INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
WHERE SB.jenis IN ('sepatu', 'baju') ORDER BY INV.idinvoice ASC, IND.iddetail ASC;

-- 5
SELECT INV.idinvoice, INV.tgl, INV.jam, INV. alamat, INV.penerima, IND.idbarang, SB.namabarang, IND.qty
FROM invoicedatail IND INNER JOIN invoices INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
ORDER BY INV.tgl ASC, INV.jam ASC, INV.idinvoice ASC;

-- 6
SELECT INV.idinvoice, INV.tgl, IND.idbarang, SB.namabarang, SB.jenis, SB.stok, IND.qty
FROM invoicedatail IND INNER JOIN invoices INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
WHERE IND.qty > 3 ORDER BY INV.idinvoice ASC, IND.qty DESC;

-- 7
SELECT IND.idbarang, SB.namabarang, SB.jenis, SB.hargabarang
FROM invoicedatail IND INNER JOIN invoices INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
WHERE INV.jam BETWEEN '09.00.00' AND '11.00.00' ORDER BY IND.idbarang ASC;

-- 8
SELECT SB.idbarang, SB.namabarang, SB.jenis, SB.hargabarang, SB.stok, IND.idinvoice, IND.qty
FROM stokbarang SB LEFT JOIN invoicedatail IND ON SB.idbarang = IND.idbarang
WHERE SB.hargabarang < 100000 ORDER BY SB.hargabarang ASC, SB.idbarang ASC;

-- 9
SELECT IND.iddetail, INV.idinvoice, INV.tgl, INV.jam, INV.kasir, INV.penerima, IND.idbarang, SB.namabarang, SB.hargabarang, IND.qty, IND.diskon, 
SB.hargabarang * IND.qty - IND.diskon stotal
FROM invoicedatail IND INNER JOIN invoices INV ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
ORDER BY IND.iddetail ASC;

-- 10
SELECT INV.alamat, COUNT(DISTINCT INV.idinvoice) jumlah_invoice, SUM(IND.qty) total_item_terjual, SUM(SB.hargabarang * IND.qty - IND.diskon) total_subtotal_item, 
SUM(DISTINCT INV.tbayar) total_tbayar
FROM invoices INV INNER JOIN invoicedatail IND ON INV.idinvoice = IND.idinvoice INNER JOIN stokbarang SB ON IND.idbarang = SB.idbarang
WHERE INV.alamat LIKE '%Gianyar%' GROUP BY INV.alamat;