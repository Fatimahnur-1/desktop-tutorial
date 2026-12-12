CREATE DATABASE IF NOT EXISTS db_ecommerce CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_ecommerce;
SET FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS detail_pembayaran, pembayaran, keranjang_belanja, stok_produk, produk, foto, kategori, brand, ukuran, warna, `user`, distributor;
SET FOREIGN_KEY_CHECKS=1;

CREATE TABLE distributor (
 kd_distributor INT AUTO_INCREMENT PRIMARY KEY, nm_distributor VARCHAR(225) NOT NULL,
 alamat TEXT, no_telp VARCHAR(13), email VARCHAR(225), nm_sales VARCHAR(225), hp_sales VARCHAR(13)
) ENGINE=InnoDB;
CREATE TABLE `user` (
 kd_user INT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(225) NOT NULL UNIQUE, password VARCHAR(255) NOT NULL,
 email VARCHAR(225), no_telpon VARCHAR(225), alamat TEXT, foto_ktp VARCHAR(225), nik VARCHAR(16)
) ENGINE=InnoDB;
CREATE TABLE warna (kd_warna INT AUTO_INCREMENT PRIMARY KEY, nm_warna VARCHAR(255) NOT NULL) ENGINE=InnoDB;
CREATE TABLE ukuran (kd_ukuran INT AUTO_INCREMENT PRIMARY KEY, nm_ukuran VARCHAR(225) NOT NULL, keterangan TEXT) ENGINE=InnoDB;
CREATE TABLE brand (kd_brand INT AUTO_INCREMENT PRIMARY KEY, nm_brand VARCHAR(225) NOT NULL, keterangan TEXT) ENGINE=InnoDB;
CREATE TABLE kategori (kd_kategori INT AUTO_INCREMENT PRIMARY KEY, nm_kategori VARCHAR(225) NOT NULL, keterangan TEXT) ENGINE=InnoDB;
CREATE TABLE foto (kd_foto INT AUTO_INCREMENT PRIMARY KEY, nm_foto VARCHAR(225), path VARCHAR(225)) ENGINE=InnoDB;
CREATE TABLE produk (
 kd_produk INT AUTO_INCREMENT PRIMARY KEY, kd_ukuran INT, kd_brand INT, kd_kategori INT, kd_warna INT, kd_foto INT, kd_distributor INT,
 nama_produk VARCHAR(225) NOT NULL, harga_jual DECIMAL(15,2) NOT NULL DEFAULT 0, harga_beli DECIMAL(15,2) NOT NULL DEFAULT 0,
 deskripsi TEXT, stok INT NOT NULL DEFAULT 0,
 FOREIGN KEY (kd_ukuran) REFERENCES ukuran(kd_ukuran) ON UPDATE CASCADE ON DELETE SET NULL,
 FOREIGN KEY (kd_brand) REFERENCES brand(kd_brand) ON UPDATE CASCADE ON DELETE SET NULL,
 FOREIGN KEY (kd_kategori) REFERENCES kategori(kd_kategori) ON UPDATE CASCADE ON DELETE SET NULL,
 FOREIGN KEY (kd_warna) REFERENCES warna(kd_warna) ON UPDATE CASCADE ON DELETE SET NULL,
 FOREIGN KEY (kd_foto) REFERENCES foto(kd_foto) ON UPDATE CASCADE ON DELETE SET NULL,
 FOREIGN KEY (kd_distributor) REFERENCES distributor(kd_distributor) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE stok_produk (
 kd_stok INT AUTO_INCREMENT PRIMARY KEY, tgl_masuk DATE NOT NULL, kd_barang INT NOT NULL,
 harga_beli DECIMAL(15,2) NOT NULL DEFAULT 0, harga_jual DECIMAL(15,2) NOT NULL DEFAULT 0,
 FOREIGN KEY (kd_barang) REFERENCES produk(kd_produk) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE keranjang_belanja (
 kd_keranjang_belanja INT AUTO_INCREMENT PRIMARY KEY, kd_user INT NOT NULL,
 tgl_keranjang DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, kd_produk INT NOT NULL, qty INT NOT NULL DEFAULT 1,
 FOREIGN KEY (kd_user) REFERENCES `user`(kd_user) ON UPDATE CASCADE ON DELETE CASCADE,
 FOREIGN KEY (kd_produk) REFERENCES produk(kd_produk) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE pembayaran (
 kd_pembayaran INT AUTO_INCREMENT PRIMARY KEY, invoice VARCHAR(6) NOT NULL UNIQUE, tgl_bayar DATE,
 status VARCHAR(50) NOT NULL DEFAULT 'Belum dibayar'
) ENGINE=InnoDB;
CREATE TABLE detail_pembayaran (
 kd_detail_pembayaran INT AUTO_INCREMENT PRIMARY KEY, kd_pembayaran INT NOT NULL, kd_produk INT NOT NULL,
 harga_jual DECIMAL(15,2) NOT NULL DEFAULT 0, harga_beli DECIMAL(15,2) NOT NULL DEFAULT 0, qty INT NOT NULL DEFAULT 1,
 FOREIGN KEY (kd_pembayaran) REFERENCES pembayaran(kd_pembayaran) ON UPDATE CASCADE ON DELETE CASCADE,
 FOREIGN KEY (kd_produk) REFERENCES produk(kd_produk) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO distributor (nm_distributor,alamat,no_telp,email,nm_sales,hp_sales) VALUES
('PT Sneaker Nusantara','Jakarta Selatan','0215550101','sales@sneakernusantara.id','Raka','081234560101'),
('CV Sport Supply','Bandung','0225550102','hello@sportsupply.id','Dina','081234560102'),
('Urban Footwear Wholesale','Tangerang','0215550103','order@urbanfootwear.id','Bima','081234560103');

INSERT INTO `user` (username,password,email,no_telpon,alamat) VALUES
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','admin@solea.test','081234567890','Jakarta'),
('customer', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi','customer@solea.test','081234567891','Depok');

INSERT INTO warna(nm_warna) VALUES ('White'),('Black'),('Cream'),('Grey'),('Navy'),('Sage Green'),('Red');
INSERT INTO ukuran(nm_ukuran,keterangan) VALUES ('38','EU'),('39','EU'),('40','EU'),('41','EU'),('42','EU'),('43','EU'),('44','EU');
INSERT INTO brand(nm_brand,keterangan) VALUES
('Nike','Sportswear and performance'),('Adidas','Sportswear and originals'),('New Balance','Running and lifestyle'),
('Converse','Classic canvas sneakers'),('Vans','Skate shoes and casual'),('Puma','Sportstyle'),('ASICS','Running performance');
INSERT INTO kategori(nm_kategori,keterangan) VALUES
('Lifestyle Sneakers','Sneakers untuk aktivitas sehari-hari'),('Running','Sepatu untuk olahraga lari'),
('Skate & Casual','Sepatu kasual dan skate'),('Court Classics','Gaya klasik court');
INSERT INTO foto(nm_foto,path) VALUES
('Nike Air Force 1','https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900'),
('Adidas Samba OG','https://images.unsplash.com/photo- AdidasSamba?w=900'),
('New Balance 574','https://images.unsplash.com/photo-1539185441755-769473a23570?w=900'),
('Converse Chuck 70','https://images.unsplash.com/photo-1495555961986-6d4c1ecb7be3?w=900'),
('Vans Old Skool','https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?w=900'),
('Puma Suede Classic','https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=900'),
('ASICS Gel-Kayano','https://images.unsplash.com/photo-1552346154-21d32810aba3?w=900'),
('Nike Dunk Low','https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=900'),
('Adidas Ultraboost','https://images.unsplash.com/photo-1608231387042-66d1773070a5?w=900'),
('New Balance 9060','https://images.unsplash.com/photo-1539185441755-769473a23570?w=900');

INSERT INTO produk(kd_ukuran,kd_brand,kd_kategori,kd_warna,kd_foto,kd_distributor,nama_produk,harga_jual,harga_beli,deskripsi,stok) VALUES
(5,1,1,1,1,1,'Nike Air Force 1 Low White',1499000,980000,'Ikon sneakers klasik dengan siluet clean dan material leather.',18),
(4,2,1,3,2,1,'Adidas Samba OG Cream',1799000,1200000,'Siluet terrace klasik dengan nuansa cream yang versatile.',12),
(5,3,1,4,3,2,'New Balance 574 Core Grey',1399000,900000,'Kenyamanan harian dengan desain heritage running.',15),
(4,4,4,1,4,2,'Converse Chuck 70 High',1199000,760000,'Canvas high-top dengan sentuhan vintage.',20),
(5,5,3,2,5,3,'Vans Old Skool Black',999000,620000,'Skate classic dengan side stripe ikonik.',22),
(4,6,1,2,6,1,'Puma Suede Classic',1099000,700000,'Suede upper dengan tampilan minimal dan timeless.',10),
(5,7,2,4,7,2,'ASICS Gel-Kayano 30',2499000,1750000,'Running shoes dengan cushioning untuk jarak jauh.',8),
(4,1,1,7,8,1,'Nike Dunk Low Retro',1699000,1120000,'Court-inspired sneaker dengan warna statement.',9),
(5,2,2,1,9,3,'Adidas Ultraboost Light',2299000,1600000,'Running shoes ringan dengan responsive cushioning.',7),
(6,3,1,3,10,2,'New Balance 9060',2399000,1650000,'Chunky lifestyle sneaker dengan desain futuristik.',6);

INSERT INTO stok_produk(tgl_masuk,kd_barang,harga_beli,harga_jual)
SELECT CURDATE(),kd_produk,harga_beli,harga_jual FROM produk;

INSERT INTO pembayaran(invoice,tgl_bayar,status) VALUES
('SL0001',CURDATE(),'Lunas'),('SL0002',NULL,'Belum dibayar');
INSERT INTO detail_pembayaran(kd_pembayaran,kd_produk,harga_jual,harga_beli,qty) VALUES
(1,1,1499000,980000,1),(1,4,1199000,760000,1),(2,5,999000,620000,1);
