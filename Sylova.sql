/*CREATE DATABASE SylovaETicaret;
GO

USE SylovaETicaret;

CREATE TABLE KATEGORILER (
	KategoriID INT IDENTITY(1,1) PRIMARY KEY,
	KategoriAdi NVARCHAR(100) NOT NULL,
	Aciklama NVARCHAR(255) NULL
);

CREATE TABLE URUNLER (
	UrunID INT IDENTITY(1,1) PRIMARY KEY,
	KategoriID INT NOT NULL,
	UrunAdi NVARCHAR(150) NOT NULL,
	Fiyat DECIMAL(10,2) NOT NULL CHECK (Fiyat >= 0),
	StokMiktari INT NOT NULL DEFAULT 0 CHECK (StokMiktari >= 0),
	CONSTRAINT FK_URUNLER_KATEGORILER FOREIGN KEY (KategoriID)
		REFERENCES KATEGORILER(KategoriID)
);

CREATE TABLE STOK_HAREKETLERI (
	HareketID INT IDENTITY(1,1) PRIMARY KEY,
	UrunID INT NOT NULL,
	HareketTuru NVARCHAR(20) NOT NULL,
	Miktar INT NOT NULL,
	Tarih DATETIME NOT NULL DEFAULT GETDATE(),
	CONSTRAINT FK_STOK_HAREKETLERI_URUNLER FOREIGN KEY (UrunID)
		REFERENCES URUNLER(UrunID)
);

CREATE TABLE MUSTERILER (
	MusteriID INT IDENTITY(1,1) PRIMARY KEY,
	Ad NVARCHAR(50) NOT NULL,
	Soyad NVARCHAR(50) NOT NULL,
	Eposta NVARCHAR(100) NOT NULL,
	Telefon NVARCHAR(20) NOT NULL,
	Adres NVARCHAR(255) NULL
);

CREATE TABLE SIPARISLER (
    SiparisID INT IDENTITY(1,1) PRIMARY KEY,
    MusteriID INT NOT NULL,
    SiparisTarihi DATETIME NOT NULL DEFAULT GETDATE(),
    SiparisDurumu NVARCHAR(30) NOT NULL DEFAULT 'Beklemede',
    ToplamTutar DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (ToplamTutar >= 0),
    CONSTRAINT FK_SIPARISLER_MUSTERILER FOREIGN KEY (MusteriID)
        REFERENCES MUSTERILER(MusteriID)
);

CREATE TABLE SIPARIS_DETAYLARI (
    DetayID INT IDENTITY(1,1) PRIMARY KEY,
    SiparisID INT NOT NULL,
    UrunID INT NOT NULL,
    Adet INT NOT NULL CHECK (Adet > 0),
    BirimFiyat DECIMAL(10,2) NOT NULL CHECK (BirimFiyat >= 0),
    CONSTRAINT FK_SIPARIS_DETAYLARI_SIPARISLER FOREIGN KEY (SiparisID) REFERENCES SIPARISLER(SiparisID),
    CONSTRAINT FK_SIPARIS_DETAYLARI_URUNLER FOREIGN KEY (UrunID) REFERENCES URUNLER(UrunID)
);

CREATE TABLE ODEMELER (
	OdemeID INT IDENTITY(1,1) PRIMARY KEY,
	SiparisID INT NOT NULL,
	OdemeTarihi DATETIME NOT NULL DEFAULT GETDATE(),
	OdemeTutari DECIMAL(10,2) NOT NULL CHECK (OdemeTutari >= 0),
	OdemeYontemi NVARCHAR(30) NOT NULL,
	OdemeDurumu NVARCHAR(30) NOT NULL DEFAULT 'Beklemede',
	CONSTRAINT FK_ODEMELER_SIPARISLER FOREIGN KEY (SiparisID)
		REFERENCES SIPARISLER(SiparisID)
);

USE SylovaETicaret;
GO

INSERT INTO KATEGORILER (KategoriAdi, Aciklama) VALUES
(N'Elbise', N'Özel günler, Davet ve Günlük Elbise Modelleri'),
(N'Takım', N'Uyumlu üst ve alt parça kombin Takımlar'),
(N'Dış Giyim', N'Kaban, Trençkot, Ceket çeşitleri'),
(N'Üst Giyim', N'Üstünüze yakışacak en iyi giyim modelleri'),
(N'Alt Giyim', N'Eşofman, Pantalon giyim modelleri'),
(N'En Çok Satanlar', N'Mağazamızın En Çok İlgi Görenleri'),
(N'2027 Modası', N'2027 Yılının En Gözdeleri'),
(N'Çantalar', N'El Çantaları');

INSERT INTO MUSTERILER (Ad, Soyad, Eposta, Telefon, Adres) VALUES
(N'Arda', N'Aydın', N'ardaaydiin87@gmail.com', N'05393995345', N'Fatih, İstanbul, Ayvansaray MH, SultanÇeşmesi Cd, No31 D2'),
(N'Sefa', N'Aydın', N'sefaaydiindp@gmail.com', N'05394541774', N'Bahçeşehir, İstanbul, Bizim Evler 11 No 49'),
(N'Sevde', N'Eyler', N'sevdeeyler2001@gmail.com', N'05385421522', N'Kestel, Bursa, Barakfakih MH, Cami Sokak, No 12'),
(N'Hasan', N'Yıldız', N'hasanyildizz25@gmail.com', N'05315243696', N'Fatih, İstanbul, Aynasızlar Sokak, No 21, Daire 3'),
(N'Zeynep', N'Yılmaz', N'zeynep.yilmaz@gmail.com', N'05321112201', N'Kadıköy, İstanbul'),
(N'Elif', N'Kaya', N'elif.kaya@example.com', N'05321112202', N'Beşiktaş, İstanbul'),
(N'Merve', N'Demir', N'mervedemir2544@gmail.com', N'05321112203', N'Bakırköy, İstanbul'),
(N'Selin', N'Çelik', N'selin.celik@gmail.com', N'05321112204', N'Üsküdar, İstanbul'),
(N'Büşra', N'Şahin', N'busra.sahin@gmail.com', N'05321112205', N'Şişli, İstanbul'),
(N'İrem', N'Yıldız', N'irem.yildiz@gmail.com', N'05321112206', N'Ataşehir, İstanbul'),
(N'Cansu', N'Yıldırım', N'cansu.yildirim@gmail.com', N'05321112207', N'Maltepe, İstanbul'),
(N'Ebru', N'Öztürk', N'ebru.ozturk@gmail.com', N'05321112208', N'Çankaya, Ankara'),
(N'Derya', N'Aydın', N'derya.aydin@gmail.com', N'05321112209', N'Konak, İzmir'),
(N'Gizem', N'Arslan', N'gizem.arslan@gmail.com', N'05321112210', N'Nilüfer, Bursa'),
(N'Sude', N'Doğan', N'sude.dogan@gmail.com', N'05321112211', N'Muratpaşa, Antalya'),
(N'Aslı', N'Kılıç', N'asli.kilic@gmail.com', N'05321112212', N'Avcılar, İstanbul'); 

INSERT INTO URUNLER (KategoriID, UrunAdi, Fiyat, StokMiktari) VALUES
(1, N'Saten Midi Elbise', 1450.00, 25),
(2, N'Keten İkili Takım', 1890.00, 18),
(3, N'Kaşe Kaban', 2750.00, 12),
(4, N'Selanik Örgü Hırka', 980.00, 30),
(5, N'Poplin Oversize Gömlek', 850.00, 40),
(6, N'Yüksek Bel Palazzo Pantolon', 1120.00, 22),
(7, N'Pileli Şifon Etek', 920.00, 28),
(8, N'Kuşaklı Krep Tulum', 1590.00, 15);

INSERT INTO SIPARISLER (MusteriID, SiparisTarihi, SiparisDurumu, ToplamTutar) VALUES
(1, '2026-10-01 10:15:00', N'Tamamlandı', 1450.00),
(2, '2026-10-03 14:20:00', N'Tamamlandı', 2870.00),
(3, '2026-10-05 09:45:00', N'Kargoda', 2750.00),
(4, '2026-10-08 16:30:00', N'Tamamlandı', 1830.00),
(5, '2026-10-10 11:05:00', N'Hazırlanıyor', 1590.00),
(6, '2026-10-12 18:10:00', N'Tamamlandı', 2370.00),
(7, '2026-10-14 13:50:00', N'Tamamlandı', 920.00),
(8, '2026-10-16 15:25:00', N'İptal Edildi', 3200.00),
(9, '2026-10-18 12:40:00', N'Tamamlandı', 1640.00),
(10, '2026-10-20 17:00:00', N'Kargoda', 1350.00),
(11, '2026-10-22 20:10:00', N'Beklemede', 1250.00),
(12, '2026-10-25 11:30:00', N'Tamamlandı', 2240.00);

INSERT INTO STOK_HAREKETLERI (UrunID, HareketTuru, Miktar, Tarih) VALUES
(20, N'Giris', 30, '2026-09-25 09:00:00'),
(20, N'Cikis', 5, '2026-10-01 10:15:00'),
(21, N'Giris', 20, '2026-09-26 10:30:00'),
(21, N'Cikis', 2, '2026-10-03 14:20:00'),
(22, N'Giris', 15, '2026-09-27 11:00:00'),
(22, N'Cikis', 3, '2026-10-05 09:45:00'),
(23, N'Giris', 35, '2026-09-28 14:00:00'),
(23, N'Cikis', 5, '2026-10-03 14:20:00'),
(24, N'Giris', 45, '2026-09-29 15:15:00'),
(24, N'Cikis', 5, '2026-10-08 16:30:00'),
(25, N'Giris', 25, '2026-09-30 16:45:00'),
(27, N'Iade', 1, '2026-10-15 10:20:00');

INSERT INTO SIPARIS_DETAYLARI (SiparisID, UrunID, Adet, BirimFiyat) VALUES
(1, 21, 1, 1450.00),
(2, 22, 1, 1890.00),
(2, 23, 1, 980.00),
(3, 24, 1, 2750.00),
(4, 25, 1, 850.00),
(4, 26, 1, 980.00),
(5, 27, 1, 1590.00),
(6, 23, 1, 1120.00),
(6, 24, 1, 1250.00),
(7, 26, 1, 920.00),
(8, 21, 1, 3200.00),
(9, 22, 1, 1120.00);

INSERT INTO ODEMELER (SiparisID, OdemeTarihi, OdemeTutari, OdemeYontemi, OdemeDurumu) VALUES
(1, '2026-10-01 10:16:00', 1450.00, N'Kredi Karti', N'Odendi'),
(2, '2026-10-03 14:21:00', 2870.00, N'Kredi Karti', N'Odendi'),
(3, '2026-10-05 09:46:00', 2750.00, N'Havale/EFT', N'Odendi'),
(4, '2026-10-08 16:31:00', 1830.00, N'Kredi Karti', N'Odendi'),
(5, '2026-10-10 11:06:00', 1590.00, N'Kapida Odeme', N'Beklemede'),
(6, '2026-10-12 18:11:00', 2370.00, N'Kredi Karti', N'Odendi'),
(7, '2026-10-14 13:51:00', 920.00, N'Havale/EFT', N'Odendi'),
(8, '2026-10-16 15:26:00', 3200.00, N'Kredi Karti', N'Iade Edildi'),
(9, '2026-10-18 12:41:00', 1640.00, N'Kredi Karti', N'Odendi'),
(10, '2026-10-20 17:01:00', 1350.00, N'Kapida Odeme', N'Beklemede'),
(11, '2026-10-22 20:11:00', 1250.00, N'Kredi Karti', N'Beklemede'),
(12, '2026-10-25 11:31:00', 2240.00, N'Kredi Karti', N'Odendi');

UPDATE SIPARISLER
SET SiparisDurumu = N'Kargoya Verildi'
WHERE SiparisID = (SELECT TOP 1 SiparisID FROM SIPARISLER ORDER BY SiparisID);
INSERT INTO KATEGORILER (KategoriAdi, Aciklama) VALUES (N'Test Kategori', N'Silinecek test kaydı');
DELETE FROM KATEGORILER WHERE KategoriAdi = N'Test Kategori';

USE SylovaETicaret;
GO


SELECT 
    MusteriID,
    CONCAT(UPPER(Ad), N' ', UPPER(Soyad)) AS BuyukHarfAdSoyad,
    LEFT(Eposta, 3) + N'***' AS MaskeliEpostaOnEk,
    CONCAT(LEFT(Ad, 1), N'. ', Soyad, N' (', Eposta, N')') AS MusteriOzet
FROM MUSTERILER;


SELECT 
    SiparisID,
    MusteriID,
    SiparisTarihi,
    GETDATE() AS SimdikiTarih,
    DATEDIFF(DAY, SiparisTarihi, GETDATE()) AS GecenGunSayisi,
    SiparisDurumu
FROM SIPARISLER;


SELECT 
    COUNT(UrunID) AS ToplamUrunCesidi,
    SUM(StokMiktari) AS ToplamStokAdedi,
    AVG(Fiyat) AS OrtalamaUrunFiyati
FROM URUNLER;


SELECT 
    OdemeYontemi,
    COUNT(OdemeID) AS IslemSayisi,
    SUM(OdemeTutari) AS ToplamOdemeTutari,
    AVG(OdemeTutari) AS OrtalamaOdemeTutari
FROM ODEMELER
GROUP BY OdemeYontemi;
SELECT UrunID, UrunAdi, Fiyat, StokMiktari
FROM URUNLER
WHERE StokMiktari > 20
ORDER BY StokMiktari DESC;


SELECT 
    m.Ad + N' ' + m.Soyad AS MusteriAdSoyad,
    s.SiparisID,
    s.SiparisTarihi,
    s.SiparisDurumu,
    u.UrunAdi,
    sd.Adet,
    sd.BirimFiyat
FROM SIPARISLER s
INNER JOIN MUSTERILER m ON s.MusteriID = m.MusteriID
INNER JOIN SIPARIS_DETAYLARI sd ON s.SiparisID = sd.SiparisID
INNER JOIN URUNLER u ON sd.UrunID = u.UrunID;

SELECT 
    k.KategoriAdi,
    COUNT(u.UrunID) AS UrunSayisi,
    SUM(u.StokMiktari) AS ToplamStok
FROM KATEGORILER k
LEFT JOIN URUNLER u ON k.KategoriID = u.KategoriID
GROUP BY k.KategoriAdi
ORDER BY UrunSayisi DESC;

SELECT UrunID, UrunAdi, Fiyat
FROM URUNLER
WHERE Fiyat > (SELECT AVG(Fiyat) FROM URUNLER);


UPDATE SIPARISLER
SET SiparisDurumu = N'Kargoya Verildi'
WHERE SiparisID = (SELECT TOP 1 SiparisID FROM SIPARISLER ORDER BY SiparisID); 


USE SylovaETicaret;
GO

CREATE OR ALTER PROCEDURE sp_YeniUrunEkle
    @KategoriID INT,
    @UrunAdi NVARCHAR(150),
    @Fiyat DECIMAL(10,2),
    @StokMiktari INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO URUNLER (KategoriID, UrunAdi, Fiyat, StokMiktari)
    VALUES (@KategoriID, @UrunAdi, @Fiyat, @StokMiktari);

    SELECT SCOPE_IDENTITY() AS EklenenUrunID;
END;
GO

CREATE OR ALTER TRIGGER trg_UrunSilindigindeStokHareketiSil
ON URUNLER
INSTEAD OF DELETE
AS
BEGIN
    SET NOCOUNT ON;

    DELETE sh
    FROM STOK_HAREKETLERI sh
    INNER JOIN deleted d ON sh.UrunID = d.UrunID;

    DELETE u
    FROM URUNLER u
    INNER JOIN deleted d ON u.UrunID = d.UrunID;
END;
GO

CREATE NONCLUSTERED INDEX IX_URUNLER_UrunAdi
ON URUNLER (UrunAdi);

CREATE NONCLUSTERED INDEX IX_SIPARISLER_MusteriID
ON SIPARISLER (MusteriID);
GO 

INSERT INTO KATEGORILER (KategoriAdi, Aciklama) VALUES
(N'Abiye', N'Özel davet ve mezuniyet abiye modelleri'),
(N'Aksesuar', N'Şal, kemer ve tamamlayıcı aksesuar ürünleri'),
(N'Triko', N'Yumuşak dokulu kazak, hırka ve süveterler'),
(N'Gömlek & Bluz', N'Klasik ve modern kesim gömlek ile bluzlar'),
(N'Etek', N'Midi, maxi ve pileli etek modelleri'),
(N'Tulum', N'Tek parça şık ve rahat tulum tasarımları'),
(N'Eşofman Takımı', N'Günlük ve spor şıklık sunan rahat takımlar');

INSERT INTO URUNLER (KategoriID, UrunAdi, Fiyat, StokMiktari) VALUES
(9, N'Drapeli Saten Abiye', 3200.00, 10),
(10, N'İpek Dokuma Şal', 420.00, 45),
(11, N'Selanik Örgü Hırka', 980.00, 30),
(12, N'Poplin Oversize Gömlek', 850.00, 40),
(13, N'Pileli Şifon Etek', 920.00, 28),
(14, N'Kuşaklı Krep Tulum', 1590.00, 15),
(15, N'Pamuklu Eşofman Takımı', 1250.00, 35);

SELECT * FROM KATEGORILER;

INSERT INTO KATEGORILER (KategoriAdi, Aciklama) VALUES (N'Test Kategori', N'Silinecek test kaydı');
DELETE FROM KATEGORILER WHERE KategoriAdi = N'Test Kategori';
SELECT 
    MusteriID,
    CONCAT(UPPER(Ad), N' ', UPPER(Soyad)) AS BuyukHarfAdSoyad,
    LEFT(Eposta, 3) + N'***' AS MaskeliEpostaOnEk,
    CONCAT(LEFT(Ad, 1), N'. ', Soyad, N' (', Eposta, N')') AS MusteriOzet
FROM MUSTERILER;

SELECT 
    SiparisID,
    MusteriID,
    SiparisTarihi,
    GETDATE() AS SimdikiTarih,
    DATEDIFF(DAY, SiparisTarihi, GETDATE()) AS GecenGunSayisi,
    SiparisDurumu
FROM SIPARISLER;

SELECT 
    OdemeYontemi,
    COUNT(OdemeID) AS IslemSayisi,
    SUM(OdemeTutari) AS ToplamOdemeTutari,
    AVG(OdemeTutari) AS OrtalamaOdemeTutari
FROM ODEMELER
GROUP BY OdemeYontemi; */
