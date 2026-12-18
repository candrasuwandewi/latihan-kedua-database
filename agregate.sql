SELECT 
COUNT(*) JML_DATA,
SUM(stok) JML_STOK,
AVG(stok) STOK_RATA,
MIN(stok) STOK_MIN,
MAX(stok) STOK_MAX
FROM stokbarang;

SELECT
jenis,
SUM(stok) JSTOK,
SUM(hargabarang*stok) NSTOK
FROM stokbarang
GROUP BY jenis
ORDER BY NSTOK DESC;

SELECT
jenis,
SUM(stok) JSTOK,
SUM(hargabarang*stok) NSTOK
FROM stokbarang
GROUP BY jenis
HAVING SUM(hargabarang*stok) > 40000000
ORDER BY NSTOK DESC;

SELECT idinvoice, IND.idbarang, namabarang, qty, hargabarang, diskon, qty*hargabarang-diskon STOTAL
FROM invoicedatail IND
INNER JOIN stokbarang SB ON IND.idbarang=SB.idbarang;

SELECT IND.idinvoice, tgl, jam, kasir,
SUM(qty*hargabarang-IND.diskon) NINV
FROM invoicedatail IND
INNER JOIN stokbarang SB ON IND.idbarang=SB.idbarang
INNER JOIN invoices INV ON IND.idinvoice=INV.idinvoice
GROUP BY idinvoice;